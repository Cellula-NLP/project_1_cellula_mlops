# Reproducible ML Project - House Price Prediction

This project demonstrates a reproducible Machine Learning pipeline using **Scikit-Learn**, **MLflow** for experiment tracking, and **DVC** for data versioning and pipeline management.

## Project Structure
- `data/raw/`: Original Kaggle dataset.
- `src/`: Python scripts for preprocessing, training, and evaluation.
- `config/params.yaml`: Hyperparameters and configuration for reproducibility.
- `dvc.yaml`: DVC pipeline definition connecting all stages.

## Setup Instructions
1. Clone the repo and navigate to the folder.
2. Create a virtual environment:
   ```bash
   python3 -m venv venv
   source venv/bin/activate