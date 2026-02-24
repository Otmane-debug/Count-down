import tkinter as tk
from tkinter import ttk, messagebox
import json
import os
from datetime import datetime, timedelta
import threading
from PIL import Image, ImageTk
import urllib.request

class CountdownApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Countdown Timer")
        self.root.geometry("500x400")
        self.root.configure(bg="#1e1e1e")
        
        # Configuration fichier de sauvegarde
        self.config_file = "countdown_config.json"
        self.countdown_running = False
        self.total_seconds = 0
        self.remaining_seconds = 0
        
        # Style
        self.setup_styles()
        
        # Créer l'interface
        self.create_widgets()
        
        # Charger la configuration précédente
        self.load_config()
        
        # Démarrer la mise à jour de l'heure actuelle
        self.update_current_time()
        
        # Vérifier si on doit reprendre le countdown ou afficher la victoire
        self.check_and_resume()
    
    def setup_styles(self):
        """Configurer les styles de l'application"""
        style = ttk.Style()
        style.theme_use('clam')
        
        # Couleurs
        bg_color = "#1e1e1e"
        fg_color = "#ffffff"
        accent_color = "#00d4ff"
        
        style.configure('TFrame', background=bg_color)
        style.configure('TLabel', background=bg_color, foreground=fg_color, font=('Segoe UI', 10))
        style.configure('TButton', font=('Segoe UI', 10))
        style.configure('Title.TLabel', background=bg_color, foreground=accent_color, font=('Segoe UI', 20, 'bold'))
        style.configure('Time.TLabel', background=bg_color, foreground=accent_color, font=('Courier', 48, 'bold'))
        style.configure('DateTime.TLabel', background=bg_color, foreground=accent_color, font=('Segoe UI', 12))
    
    def create_widgets(self):
        """Créer les widgets de l'interface"""
        # Frame principal
        main_frame = ttk.Frame(self.root)
        main_frame.pack(fill=tk.BOTH, expand=True, padx=20, pady=20)
        
        # Titre
        title_label = ttk.Label(main_frame, text="Countdown Timer", style='Title.TLabel')
        title_label.pack(pady=(0, 20), anchor='center')
        
        # Affichage de l'heure et date actuelle
        self.datetime_label = ttk.Label(main_frame, text="", style='DateTime.TLabel')
        self.datetime_label.pack(pady=(0, 20), anchor='center')
        
        # Affichage du countdown
        self.countdown_display = ttk.Label(main_frame, text="00:00:00:00", style='Time.TLabel')
        self.countdown_display.pack(pady=(0, 30), anchor='center')
        
        # Frame pour les contrôles
        control_frame = ttk.Frame(main_frame)
        control_frame.pack(anchor='center', pady=(0, 20))
        
        # Jour
        ttk.Label(control_frame, text="Jour:").grid(row=0, column=0, sticky=tk.E, pady=5, padx=(0, 5))
        self.day_var = tk.StringVar(value="0")
        self.day_spinbox = ttk.Spinbox(control_frame, from_=0, to=365, textvariable=self.day_var, width=5)
        self.day_spinbox.grid(row=0, column=1, sticky=tk.W, padx=(0, 20))
        
        # Heure
        ttk.Label(control_frame, text="Heure:").grid(row=0, column=2, sticky=tk.E, pady=5, padx=(0, 5))
        self.hour_var = tk.StringVar(value="0")
        self.hour_spinbox = ttk.Spinbox(control_frame, from_=0, to=23, textvariable=self.hour_var, width=5)
        self.hour_spinbox.grid(row=0, column=3, sticky=tk.W, padx=(0, 20))
        
        # Minute
        ttk.Label(control_frame, text="Minute:").grid(row=1, column=0, sticky=tk.E, pady=5, padx=(0, 5))
        self.minute_var = tk.StringVar(value="0")
        self.minute_spinbox = ttk.Spinbox(control_frame, from_=0, to=59, textvariable=self.minute_var, width=5)
        self.minute_spinbox.grid(row=1, column=1, sticky=tk.W, padx=(0, 20))
        
        # Seconde
        ttk.Label(control_frame, text="Seconde:").grid(row=1, column=2, sticky=tk.E, pady=5, padx=(0, 5))
        self.second_var = tk.StringVar(value="0")
        self.second_spinbox = ttk.Spinbox(control_frame, from_=0, to=59, textvariable=self.second_var, width=5)
        self.second_spinbox.grid(row=1, column=3, sticky=tk.W, padx=(0, 20))
        
        # Frame pour les boutons
        button_frame = ttk.Frame(main_frame)
        button_frame.pack(anchor='center', pady=(20, 0))
        
        # Bouton Commencer
        self.start_button = ttk.Button(button_frame, text="Commencer", command=self.start_countdown)
        self.start_button.pack(side=tk.LEFT, padx=5)
        
        # Bouton Pause/Reprendre
        self.pause_button = ttk.Button(button_frame, text="Pause", command=self.pause_countdown, state=tk.DISABLED)
        self.pause_button.pack(side=tk.LEFT, padx=5)
        
        # Bouton Réinitialiser
        self.reset_button = ttk.Button(button_frame, text="Réinitialiser", command=self.reset_countdown)
        self.reset_button.pack(side=tk.LEFT, padx=5)
    
    def update_current_time(self):
        """Mettre à jour l'heure et la date actuelles"""
        now = datetime.now()
        date_str = now.strftime("%d/%m/%Y")
        time_str = now.strftime("%H:%M:%S")
        self.datetime_label.config(text=f"{date_str}  {time_str}")
        self.root.after(1000, self.update_current_time)
    
    def start_countdown(self):
        """Démarrer le countdown"""
        if self.countdown_running:
            return
        
        try:
            days = int(self.day_var.get())
            hours = int(self.hour_var.get())
            minutes = int(self.minute_var.get())
            seconds = int(self.second_var.get())
            
            self.total_seconds = days * 86400 + hours * 3600 + minutes * 60 + seconds
            
            if self.total_seconds <= 0:
                messagebox.showwarning("Erreur", "Veuillez entrer un temps valide")
                return
            
            self.remaining_seconds = self.total_seconds
            self.countdown_running = True
            
            # Désactiver les controls
            self.day_spinbox.config(state=tk.DISABLED)
            self.hour_spinbox.config(state=tk.DISABLED)
            self.minute_spinbox.config(state=tk.DISABLED)
            self.second_spinbox.config(state=tk.DISABLED)
            self.start_button.config(state=tk.DISABLED)
            self.pause_button.config(state=tk.NORMAL)
            
            # Sauvegarder la configuration
            self.save_config()
            
            # Démarrer le countdown dans un thread
            threading.Thread(target=self.run_countdown, daemon=True).start()
            
        except ValueError:
            messagebox.showerror("Erreur", "Veuillez entrer des nombres valides")
    
    def run_countdown(self):
        """Exécuter le countdown"""
        while self.countdown_running and self.remaining_seconds > 0:
            self.update_display()
            self.save_config()
            import time
            time.sleep(1)
            self.remaining_seconds -= 1
        
        if self.remaining_seconds <= 0:
            self.countdown_running = False
            self.remaining_seconds = 0
            self.update_display()
            self.root.after(0, self.show_victory_gif)
            self.save_config()
    
    def update_display(self):
        """Mettre à jour l'affichage du countdown"""
        days = self.remaining_seconds // 86400
        hours = (self.remaining_seconds % 86400) // 3600
        minutes = (self.remaining_seconds % 3600) // 60
        seconds = self.remaining_seconds % 60
        
        display_text = f"{days:02d}:{hours:02d}:{minutes:02d}:{seconds:02d}"
        self.countdown_display.config(text=display_text)
    
    def pause_countdown(self):
        """Mettre en pause le countdown"""
        if self.countdown_running:
            self.countdown_running = False
            self.pause_button.config(text="Reprendre")
            self.save_config()
        else:
            self.countdown_running = True
            self.pause_button.config(text="Pause")
            threading.Thread(target=self.run_countdown, daemon=True).start()
    
    def reset_countdown(self):
        """Réinitialiser le countdown"""
        self.countdown_running = False
        self.remaining_seconds = 0
        self.total_seconds = 0
        
        # Réactiver les controls
        self.day_spinbox.config(state=tk.NORMAL)
        self.hour_spinbox.config(state=tk.NORMAL)
        self.minute_spinbox.config(state=tk.NORMAL)
        self.second_spinbox.config(state=tk.NORMAL)
        self.start_button.config(state=tk.NORMAL)
        self.pause_button.config(state=tk.DISABLED, text="Pause")
        
        # Réinitialiser les valeurs
        self.day_var.set("0")
        self.hour_var.set("0")
        self.minute_var.set("0")
        self.second_var.set("0")
        
        self.update_display()
        self.clear_config()
    
    def save_config(self):
        """Sauvegarder la configuration"""
        config = {
            "remaining_seconds": self.remaining_seconds,
            "countdown_running": self.countdown_running,
            "last_saved": datetime.now().isoformat()
        }
        with open(self.config_file, 'w') as f:
            json.dump(config, f)
    
    def load_config(self):
        """Charger la configuration précédente"""
        if os.path.exists(self.config_file):
            try:
                with open(self.config_file, 'r') as f:
                    config = json.load(f)
                    self.remaining_seconds = config.get("remaining_seconds", 0)
                    self.countdown_running = config.get("countdown_running", False)
                    
                    if self.remaining_seconds > 0:
                        self.update_display()
            except:
                pass
    
    def check_and_resume(self):
        """Vérifier et reprendre le countdown si nécessaire"""
        # Vérifier si le countdown était terminé
        if self.remaining_seconds == 0 and os.path.exists(self.config_file):
            try:
                with open(self.config_file, 'r') as f:
                    config = json.load(f)
                    if config.get("countdown_running") == False and config.get("remaining_seconds") == 0:
                        # Le countdown était terminé, afficher la victoire
                        self.root.after(500, self.show_victory_gif)
                        return
            except:
                pass
        
        if self.countdown_running and self.remaining_seconds > 0:
            # Calculer le temps écoulé pendant l'arrêt et ajuster remaining_seconds
            if os.path.exists(self.config_file):
                try:
                    with open(self.config_file, 'r') as f:
                        config = json.load(f)
                        last_saved_str = config.get("last_saved", "")
                        if last_saved_str:
                            last_saved = datetime.fromisoformat(last_saved_str)
                            elapsed = (datetime.now() - last_saved).total_seconds()
                            self.remaining_seconds = max(0, self.remaining_seconds - int(elapsed))
                except:
                    pass
            
            # Reprendre le countdown automatiquement
            self.day_spinbox.config(state=tk.DISABLED)
            self.hour_spinbox.config(state=tk.DISABLED)
            self.minute_spinbox.config(state=tk.DISABLED)
            self.second_spinbox.config(state=tk.DISABLED)
            self.start_button.config(state=tk.DISABLED)
            self.pause_button.config(state=tk.NORMAL)
            
            threading.Thread(target=self.run_countdown, daemon=True).start()
    
    def clear_config(self):
        """Effacer la configuration sauvegardée"""
        if os.path.exists(self.config_file):
            os.remove(self.config_file)
    
    def show_victory_gif(self):
        """Afficher un GIF de victoire"""
        # Créer une fenêtre de victoire
        victory_window = tk.Toplevel(self.root)
        victory_window.title("🎉 Victoire! 🎉")
        victory_window.geometry("480x268")
        victory_window.configure(bg="#1e1e1e")
        victory_window.resizable(False, False)
        victory_window.attributes('-topmost', True)
        
        try:
            # Chemin du GIF local
            gif_path = "victory.gif"
            
            # Si le GIF n'existe pas, le télécharger
            if not os.path.exists(gif_path):
                try:
                    # Télécharger un GIF de victoire depuis une source
                    url = "https://media4.giphy.com/media/v1.Y2lkPTc5MGI3NjExZm5rd3ZqZHVhenV3b20xamF5cmxuNXA5aDV5MmRtYXdwMGd4cnI5byZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3vPAVUcLAbIGs/giphy.gif"
                    urllib.request.urlretrieve(url, gif_path)
                except:
                    # Si le téléchargement échoue, afficher juste du texte
                    label = ttk.Label(victory_window, text="🎉 Félicitations! 🎉\nLe compte à rebours est terminé!", 
                                    style='Title.TLabel')
                    label.pack(expand=True, pady=20)
                    close_btn = ttk.Button(victory_window, text="Fermer", command=victory_window.destroy)
                    close_btn.pack(pady=10)
                    return
            
            # Ouvrir et afficher le GIF
            if os.path.exists(gif_path):
                gif = Image.open(gif_path)
                frames = []
                durations = []
                
                try:
                    while True:
                        duration = gif.info.get('duration', 100)
                        durations.append(duration)
                        frames.append(ImageTk.PhotoImage(gif.convert('RGB')))
                        gif.seek(gif.tell() + 1)
                except EOFError:
                    pass
                
                # Frame pour le GIF et le bouton
                main_frame = ttk.Frame(victory_window)
                main_frame.pack(fill=tk.BOTH, expand=True, padx=10, pady=10)
                
                label = ttk.Label(main_frame)
                label.pack(expand=True, padx=10, pady=10)
                
                # Bouton de fermeture
                close_btn = ttk.Button(main_frame, text="Fermer", command=victory_window.destroy)
                close_btn.pack(pady=10)
                
                # Animer le GIF
                def animate(frame_idx=0):
                    if victory_window.winfo_exists():
                        label.config(image=frames[frame_idx])
                        next_frame = (frame_idx + 1) % len(frames)
                        victory_window.after(durations[frame_idx], animate, next_frame)
                
                animate()
            
        except Exception as e:
            # Fallback: afficher juste du texte
            label = ttk.Label(victory_window, text="🎉 Félicitations! 🎉\nLe compte à rebours est terminé!", 
                            style='Title.TLabel')
            label.pack(expand=True, pady=20)
            close_btn = ttk.Button(victory_window, text="Fermer", command=victory_window.destroy)
            close_btn.pack(pady=10)


def main():
    root = tk.Tk()
    app = CountdownApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()
