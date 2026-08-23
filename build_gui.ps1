Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

try {

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

$LogDir = Join-Path $ScriptDir "build_logs"
if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir | Out-Null }

$script:exePath = $null

# ---- Fenetre principale ----
$form = New-Object System.Windows.Forms.Form
$form.Text = "Countdown Timer - Installation"
$form.Size = New-Object System.Drawing.Size(440, 190)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$form.TopMost = $true
try {
    $form.Icon = New-Object System.Drawing.Icon((Join-Path $ScriptDir "icon.ico"))
} catch {}

$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Text = "Preparation..."
$lblStatus.Location = New-Object System.Drawing.Point(20, 20)
$lblStatus.Size = New-Object System.Drawing.Size(390, 40)
$lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$form.Controls.Add($lblStatus)

$progressBar = New-Object System.Windows.Forms.ProgressBar
$progressBar.Location = New-Object System.Drawing.Point(20, 70)
$progressBar.Size = New-Object System.Drawing.Size(390, 25)
$progressBar.Minimum = 0
$progressBar.Maximum = 100
$progressBar.Value = 0
$form.Controls.Add($progressBar)

$btnLaunch = New-Object System.Windows.Forms.Button
$btnLaunch.Text = "Lancer l'application"
$btnLaunch.Location = New-Object System.Drawing.Point(180, 110)
$btnLaunch.Size = New-Object System.Drawing.Size(140, 30)
$btnLaunch.Enabled = $false
$btnLaunch.Add_Click({
    if ($script:exePath -and (Test-Path $script:exePath)) {
        Start-Process -FilePath $script:exePath -WorkingDirectory (Split-Path $script:exePath)
    }
    $form.Close()
})
$form.Controls.Add($btnLaunch)

$btnClose = New-Object System.Windows.Forms.Button
$btnClose.Text = "Fermer"
$btnClose.Location = New-Object System.Drawing.Point(330, 110)
$btnClose.Size = New-Object System.Drawing.Size(80, 30)
$btnClose.Enabled = $false
$btnClose.Add_Click({ $form.Close() })
$form.Controls.Add($btnClose)

function Set-Status {
    param([string]$Text, [int]$Percent)
    $lblStatus.Text = $Text
    $progressBar.Value = [Math]::Min([Math]::Max($Percent, 0), 100)
    [System.Windows.Forms.Application]::DoEvents()
}

function Show-ErrorAndExit {
    param([string]$Message, [string]$LogPath)
    $fullMsg = $Message
    if ($LogPath -and (Test-Path $LogPath) -and (Get-Content $LogPath -Raw -ErrorAction SilentlyContinue)) {
        $fullMsg += "`r`n`r`nDetails dans : $LogPath"
    }
    [System.Windows.Forms.MessageBox]::Show($fullMsg, "Erreur d'installation", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error) | Out-Null
    $form.Close()
}

function Invoke-Hidden {
    param(
        [string]$FilePath,
        [string]$Arguments,
        [string]$OutLog,
        [string]$ErrLog
    )
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $FilePath
    $psi.Arguments = $Arguments
    $psi.WorkingDirectory = $ScriptDir
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true

    $proc = [System.Diagnostics.Process]::Start($psi)
    $stdoutTask = $proc.StandardOutput.ReadToEndAsync()
    $stderrTask = $proc.StandardError.ReadToEndAsync()

    while (-not $proc.HasExited) {
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 150
    }
    $proc.WaitForExit()

    if ($OutLog) { Set-Content -Path $OutLog -Value $stdoutTask.Result -Encoding UTF8 }
    if ($ErrLog) { Set-Content -Path $ErrLog -Value $stderrTask.Result -Encoding UTF8 }

    return $proc.ExitCode
}

function Start-BuildProcess {
    try {
        # ---- 1. Verification de Python ----
        Set-Status "Verification de Python..." 5
        $pythonCmd = Get-Command python -ErrorAction SilentlyContinue

        if (-not $pythonCmd) {
            # ---- 2. Telechargement et installation de Python ----
            Set-Status "Python introuvable. Telechargement en cours..." 10
            $pyVersion = "3.12.4"
            $pyInstaller = Join-Path $env:TEMP "python-installer.exe"
            $pyUrl = "https://www.python.org/ftp/python/$pyVersion/python-$pyVersion-amd64.exe"

            try {
                Invoke-WebRequest -Uri $pyUrl -OutFile $pyInstaller -UseBasicParsing
            } catch {
                Show-ErrorAndExit "Impossible de telecharger Python. Verifiez votre connexion internet." $null
                return
            }

            Set-Status "Installation de Python en cours..." 20
            Invoke-Hidden -FilePath $pyInstaller -Arguments "/quiet InstallAllUsers=0 PrependPath=1 Include_test=0 Include_launcher=1" -OutLog $null -ErrLog $null | Out-Null
            Remove-Item $pyInstaller -Force -ErrorAction SilentlyContinue

            # Rafraichir le PATH de la session courante
            $machinePath = [System.Environment]::GetEnvironmentVariable('Path', 'Machine')
            $userPath = [System.Environment]::GetEnvironmentVariable('Path', 'User')
            $env:Path = "$machinePath;$userPath"

            $pythonCmd = Get-Command python -ErrorAction SilentlyContinue
            if (-not $pythonCmd) {
                Show-ErrorAndExit "L'installation automatique de Python a echoue. Installez-le manuellement depuis https://python.org puis relancez ce script." $null
                return
            }
        }

        # ---- 3. Installation des prerequis ----
        Set-Status "Installation des prerequis..." 40
        $pipErrLog = Join-Path $LogDir "pip_error.log"
        Invoke-Hidden -FilePath "python" -Arguments "-m pip install --upgrade pip --quiet --disable-pip-version-check" -OutLog $null -ErrLog $null | Out-Null
        $exitCode = Invoke-Hidden -FilePath "python" -Arguments "-m pip install -r requirements.txt --quiet --disable-pip-version-check" -OutLog $null -ErrLog $pipErrLog

        if ($exitCode -ne 0) {
            Show-ErrorAndExit "Erreur lors de l'installation des prerequis." $pipErrLog
            return
        }

        # ---- 4. Creation de l'executable ----
        Set-Status "Creation de l'executable (peut prendre 1-2 minutes)..." 65
        $buildErrLog = Join-Path $LogDir "build_error.log"
        $pyInstallerArgs = '-m PyInstaller --onefile --windowed --icon=icon.ico --add-data "victory.gif;." --name "Countdown Timer" Code.py'
        $exitCode = Invoke-Hidden -FilePath "python" -Arguments $pyInstallerArgs -OutLog $null -ErrLog $buildErrLog

        $exePath = Join-Path $ScriptDir "dist\Countdown Timer.exe"
        if ($exitCode -ne 0 -or -not (Test-Path $exePath)) {
            Show-ErrorAndExit "Erreur lors de la creation de l'executable." $buildErrLog
            return
        }
        $script:exePath = $exePath

        # ---- 5. Creation du raccourci Bureau ----
        Set-Status "Creation du raccourci sur le Bureau..." 90

        $startupShortcut = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Startup\Countdown Timer.lnk"
        if (Test-Path $startupShortcut) { Remove-Item $startupShortcut -Force -ErrorAction SilentlyContinue }

        $desktopShortcut = Join-Path $env:USERPROFILE "Desktop\Countdown Timer.lnk"
        $wshShell = New-Object -ComObject WScript.Shell
        $shortcut = $wshShell.CreateShortcut($desktopShortcut)
        $shortcut.TargetPath = $exePath
        $shortcut.WorkingDirectory = Join-Path $ScriptDir "dist"
        $shortcut.IconLocation = "$exePath,0"
        $shortcut.Save()

        Set-Status "Installation terminee ! Raccourci cree sur le Bureau." 100
        $btnLaunch.Enabled = $true
        $btnClose.Enabled = $true

    } catch {
        Show-ErrorAndExit "Erreur inattendue : $($_.Exception.Message)" $null
    }
}

$form.Add_Shown({
    $form.Activate()
    Start-BuildProcess
})

[System.Windows.Forms.Application]::Run($form)

} catch {
    [System.Windows.Forms.MessageBox]::Show(
        "L'installateur a rencontre une erreur fatale et n'a pas pu demarrer :`r`n`r`n$($_.Exception.Message)",
        "Countdown Timer - Erreur",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    ) | Out-Null
}
