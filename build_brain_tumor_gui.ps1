import tkinter as tk
from tkinter import filedialog, messagebox
from PIL import Image, ImageTk
from ultralytics import YOLO
import os

# ---------------- Splash Screen ----------------
class SplashScreen(tk.Toplevel):
    def __init__(self, root):
        super().__init__(root)
        self.overrideredirect(True)
        self.geometry("400x200+500+250")
        self.config(bg="#2c3e50")
        
        label_title = tk.Label(self, text="Brain Tumor Detection", font=("Helvetica", 20, "bold"), fg="white", bg="#2c3e50")
        label_title.pack(pady=40)
        
        label_author = tk.Label(self, text="Designed by Olusoji Matthew", font=("Helvetica", 12), fg="white", bg="#2c3e50")
        label_author.pack(pady=10)
        
        self.after(2500, self.destroy)  # Close splash screen after 2.5s

# ---------------- Main Application ----------------
class BrainTumorGUI(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Brain Tumor Detection GUI")
        self.geometry("900x600")
        self.config(bg="#ecf0f1")
        self.resizable(False, False)

        # Load YOLO model
        model_path = "model/best.pt"
        if not os.path.exists(model_path):
            messagebox.showerror("Error", f"Model not found at {model_path}")
            self.destroy()
            return
        self.model = YOLO(model_path)

        self.image_path = None
        self.img_display = None

        # ---------------- GUI Layout ----------------
        # Top Frame
        top_frame = tk.Frame(self, bg="#34495e", height=50)
        top_frame.pack(fill="x")
        tk.Label(top_frame, text="Brain Tumor Detection", font=("Helvetica", 16, "bold"), fg="white", bg="#34495e").pack(pady=10)

        # Left Frame for Buttons
        left_frame = tk.Frame(self, bg="#bdc3c7", width=200)
        left_frame.pack(side="left", fill="y")

        tk.Button(left_frame, text="Load Image", command=self.load_image, width=20, bg="#3498db", fg="white", font=("Helvetica", 12)).pack(pady=20)
        tk.Button(left_frame, text="Run Detection", command=self.run_detection, width=20, bg="#2ecc71", fg="white", font=("Helvetica", 12)).pack(pady=20)
        tk.Button(left_frame, text="Save Result", command=self.save_result, width=20, bg="#e67e22", fg="white", font=("Helvetica", 12)).pack(pady=20)
        tk.Button(left_frame, text="Exit", command=self.destroy, width=20, bg="#e74c3c", fg="white", font=("Helvetica", 12)).pack(pady=20)

        # Right Frame for Image Display
        self.right_frame = tk.Frame(self, bg="#ecf0f1")
        self.right_frame.pack(side="right", expand=True, fill="both")
        self.canvas = tk.Canvas(self.right_frame, bg="#ecf0f1", width=650, height=550)
        self.canvas.pack()

    # ---------------- Button Functions ----------------
    def load_image(self):
        path = filedialog.askopenfilename(filetypes=[("Image files", "*.jpg *.jpeg *.png")])
        if path:
            self.image_path = path
            img = Image.open(path)
            img = img.resize((650, 550))
            self.img_display = ImageTk.PhotoImage(img)
            self.canvas.create_image(0, 0, anchor="nw", image=self.img_display)
            self.update()

    def run_detection(self):
        if not self.image_path:
            messagebox.showwarning("Warning", "Please load an image first.")
            return
        results = self.model.predict(self.image_path, save=False)
        results_img_path = results[0].plot(save=False)
        img = Image.fromarray(results_img_path)
        img = img.resize((650, 550))
        self.img_display = ImageTk.PhotoImage(img)
        self.canvas.create_image(0, 0, anchor="nw", image=self.img_display)
        self.update()
        messagebox.showinfo("Info", "Detection complete!")

    def save_result(self):
        if not self.image_path:
            messagebox.showwarning("Warning", "No result to save.")
            return
        save_path = filedialog.asksaveasfilename(defaultextension=".png", filetypes=[("PNG files", "*.png")])
        if save_path:
            img = self.model.predict(self.image_path, save=False)[0].plot(save=False)
            Image.fromarray(img).save(save_path)
            messagebox.showinfo("Info", f"Result saved at {save_path}")

# ---------------- Run App ----------------
if __name__ == "__main__":
    root = BrainTumorGUI()
    splash = SplashScreen(root)
    root.wait_window(splash)
    root.mainloop()
