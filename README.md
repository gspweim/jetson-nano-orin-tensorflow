# TensorFlow on Jetson Orin Nano (JetPack 6.1)

This repository contains the environment configuration to run **TensorFlow 2.16.1** with GPU acceleration (CUDA) on an NVIDIA Jetson Orin Nano using **JetPack 6.1**.

## 📂 File Structure

| File | Description |
| :--- | :--- |
| `Dockerfile` | Defines the Ubuntu 22.04 environment, CUDA paths, and installs the NVIDIA-optimized TensorFlow wheel. |
| `build.sh` | A helper script to build the Docker image with the correct tag (`orin-nano-tf:jp6.1`). |
| `run.sh` | Launches the container with GPU access, shared networking, and local folder mounting. |
| `clear_all_dockers.sh` | A utility script to stop all running containers and remove unused images/layers to save disk space. |

---

## 🚀 Getting Started

### 1. Build the Image
Before running for the first time, build the container:
```bash
chmod +x build.sh
./build.sh

### 2. Run interactively 
lets you run the and automatically enter the container to run your scripts
chmod +x run.sh
./run.sh

### 3. Clear out all the dockers, caution!
chmod +x clear_all_dockers.sh
./clear_all_dockers.sh

Tech Stack
Base Image: L4T-JetPack r36.4.0 (Ubuntu 22.04)

TensorFlow: 2.16.1+nv (NVIDIA Optimized)

NumPy: < 2.0 (Compatibility fix for JetPack)
Pandas: < 2.0
Scikit-learn: For your Keras needs
vi: So you can edit things
Hardware: NVIDIA Jetson Orin Nano
