# ===============================
# Build Brain Tumor Detection GUI
# ===============================

# Path to Python 3.10
$python = "C:\Users\USER\AppData\Local\Programs\Python\Python310\python.exe"

# Check if model exists
$modelPath = ".\model\best.pt"
if (-Not (Test-Path $modelPath)) {
    Write-Host "Model not found! Please place best.pt in model folder."
    exit
}

# Install required packages
Write-Host "Installing required Python packages..."
& $python -m pip install --upgrade pip
& $python -m pip install ultralytics pillow pyinstaller

# Optional: Add custom icon path
$iconPath = ".\icon.ico"
if (-Not (Test-Path $iconPath)) {
    Write-Host "Icon not found, the exe will have default icon."
    $iconOption = ""
} else {
    $iconOption = "--icon=`"$iconPath`""
}

# Build the .exe
Write-Host "Building the executable..."
& $python -m pyinstaller --onefile --windowed $iconOption --add-data "model\best.pt;model" brain_tumor_gui_splash.py

Write-Host "`nBuild complete! Your .exe is in the 'dist' folder."
