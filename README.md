# MLOps Internship Projects - Cellula Technologies

Welcome to my repository containing the assignments and research projects completed during my MLOps Internship at Cellula Technologies. 

This repository is divided into three main directories, covering Linux system administration, networking research, and end-to-end Machine Learning pipeline orchestration.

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

### 3. [`Reproducible_ml_project/`](./Reproducible_ml_project)
An end-to-end Machine Learning project demonstrating MLOps best practices using **Scikit-Learn**, **MLflow**, and **DVC**.
* **Objective:** Predict house prices based on Kaggle dataset features.
* **Experiment Tracking (MLflow):** Tracks hyperparameters, evaluation metrics (MAE, RMSE, R²), and model artifacts. Includes visual plots for Actual vs. Predicted prices.
* **Data Versioning (DVC):** Manages dataset versions independently of Git and defines a reproducible pipeline (`preprocess` ➔ `train` ➔ `evaluate`) using `dvc.yaml`.
* **Reproducibility:** Fully driven by a `params.yaml` configuration file and fixed random seeds.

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

# 5. View experiment tracking dashboard
mlflow ui