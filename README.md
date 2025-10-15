# 🧠 Brain Tumor Detection Dataset

This repository contains the annotated dataset and configuration files for **Brain Tumor Detection** using YOLO-based deep learning models.  
The dataset is prepared and annotated for computer vision tasks such as object detection and classification.

---

## 📁 Project Structure

brain_tumor_annot/
├── train/
│ ├── images/
│ └── labels/
├── valid/
│ ├── images/
│ └── labels/
├── test/
│ ├── images/
│ └── labels/
├── data.yaml
└── README.md

yaml
Copy code

- **train/** → training images and labels  
- **valid/** → validation images and labels  
- **test/** → testing images and labels  
- **data.yaml** → dataset configuration file used for YOLO training  

---

## ⚙️ YOLO Configuration

```yaml
train: ../train/images
val: ../valid/images
test: ../test/images

nc: 1
names: ['brain_tumour']
🚀 Training Example (YOLOv8)
To train this dataset with YOLOv8, run:

bash
Copy code
yolo detect train data=data.yaml model=yolov8n.pt epochs=100 imgsz=640
This command will train the model using the configuration in data.yaml.

📊 Dataset Source
Workspace: Fizsystems

Project: Brain Tumour Detection

Tool Used: Roboflow

👨‍💻 Author
Olusoji Matthew

🔗 LinkedIn Profile

🧩 GitHub: Fizsystems

📜 License
This dataset is private and intended for research and educational purposes only.
Unauthorized distribution is not permitted.

yaml
Copy code

---

### ✅ To add it to your repo

Run this in your PowerShell terminal:

```bash
@"
# 🧠 Brain Tumor Detection Dataset

This repository contains the annotated dataset and configuration files for **Brain Tumor Detection** using YOLO-based deep learning models.  
The dataset is prepared and annotated for computer vision tasks such as object detection and classification.

---

## 📁 Project Structure

brain_tumor_annot/
├── train/
│   ├── images/
│   └── labels/
├── valid/
│   ├── images/
│   └── labels/
├── test/
│   ├── images/
│   └── labels/
├── data.yaml
└── README.md

- **train/** → training images and labels  
- **valid/** → validation images and labels  
- **test/** → testing images and labels  
- **data.yaml** → dataset configuration file used for YOLO training  

---

## ⚙️ YOLO Configuration

train: ../train/images
val: ../valid/images
test: ../test/images

nc: 1
names: ['brain_tumour']

---

## 🚀 Training Example (YOLOv8)

To train this dataset with **YOLOv8**, run:

yolo detect train data=data.yaml model=yolov8n.pt epochs=100 imgsz=640

---

## 📊 Dataset Source

- **Workspace:** Fizsystems  
- **Project:** Brain Tumour Detection  
- **Tool Used:** [Roboflow](https://roboflow.com)

---

## 👨‍💻 Author

**Olusoji Matthew**  
- 🔗 [LinkedIn Profile](https://www.linkedin.com/in/olusoji-matthew-aab97a23a)  
- 🧩 GitHub: [Fizsystems](https://github.com/Fizsystems)

---

## 📜 License

This dataset is private and intended for research and educational purposes only.  
Unauthorized distribution is not permitted.
"@ | Out-File -Encoding utf8 README.md