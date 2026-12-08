# MLOps Internship Projects - Cellula Technologies

Welcome to my repository containing the assignments and research projects completed during my MLOps Internship at Cellula Technologies. 

This repository is divided into four main directories, covering Linux system administration, networking research, Docker command practice, and end-to-end Machine Learning pipeline orchestration.

---

## 📂 Repository Structure

### 1. [`Linux_commands/`](./Linux_commands)
A collection of 11 Bash scripting assignments designed to build foundational Linux administration skills. 
* **Topics Covered:** File and directory management, text processing, permissions, process control, and automation.
* **Highlights:** Includes scripts for an Automated File Organizer, a File Information Checker, and a Project Directory Generator.

### 2. [`Linux_research/`](./Linux_research)
A comprehensive research assignment on Linux Networking commands, structured into three distinct PDF reports.
* **Part 1 (Fundamentals):** `ip`, `ifconfig`, `hostname`, `ping`, `traceroute`, `mtr`.
* **Part 2 (Diagnostics):** `ss`, `netstat`, `nslookup`, `dig`, `curl`, `wget`, `nc`.
* **Part 3 (Advanced):** `tcpdump`, `ethtool`, `ip route`, `arp`, `tracepath`, `nmap`.
* **Highlights:** Each report includes command syntax, practical terminal screenshots, real-world use cases, and comparison tables.

### 3. [`Docker_commands/`](./Docker_commands)
A collection of 15 Bash scripting assignments focused on Docker containerization and lifecycle management.
* **Topics Covered:** Container management, image building, port mapping, volumes, networks, and Docker Compose.

### 4. [`Reproducible_ml_project/`](./Reproducible_ml_project)
An end-to-end Machine Learning project demonstrating MLOps best practices using **Scikit-Learn**, **MLflow**, **DVC**, **FastAPI**, and **Docker**.
* **Objective:** Predict house prices based on Kaggle dataset features.
* **Experiment Tracking (MLflow):** Tracks hyperparameters, evaluation metrics, and model artifacts. Includes visual plots for Actual vs. Predicted prices.
* **Data Versioning (DVC):** Manages dataset versions independently of Git and defines a reproducible pipeline (`preprocess` ➔ `train` ➔ `evaluate`).
* **Deployment & Testing (New):** Exposes the trained model via a **FastAPI** REST API, containerizes the app with a **Dockerfile**, and includes automated **Pytest** tests for data preprocessing, model predictions, and API endpoints.

---

## 🚀 Quick Start (MLOps Project)

To reproduce the Machine Learning pipeline locally:

```bash
# 1. Navigate to the project directory
cd Reproducible_ml_project

# 2. Set up the virtual environment
python3 -m venv venv
source venv/bin/activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Run the reproducible DVC pipeline
dvc repro

# 5. Run automated tests (Pytest)
pytest tests/ -v

# 6. Build and run the Docker container
docker build -t house-price-api .
docker run -d -p 8000:8000 --name ml-api house-price-api
# (API Swagger UI available at http://localhost:8000/docs)

# 7. View experiment tracking dashboard
mlflow ui