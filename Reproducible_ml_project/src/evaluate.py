import pandas as pd
import yaml
import mlflow
import joblib
import json
import os
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
import numpy as np

def evaluate():
    # Load data and model
    test_df = pd.read_csv("data/processed/test.csv")
    X_test = test_df.drop(columns=['price'])
    y_test = test_df['price']
    model = joblib.load("models/model.pkl")

    # Predict
    preds = model.predict(X_test)

    # Calculate metrics
    mae = mean_absolute_error(y_test, preds)
    mse = mean_squared_error(y_test, preds)
    rmse = np.sqrt(mse)
    r2 = r2_score(y_test, preds)

    metrics = {"MAE": mae, "MSE": mse, "RMSE": rmse, "R2": r2}

    # Save metrics for DVC
    os.makedirs("reports", exist_ok=True)
    with open("reports/metrics.json", "w") as f:
        json.dump(metrics, f, indent=4)

    # Log to MLflow (assuming this is part of the last active run)
    mlflow.log_metrics(metrics)
    print(f"Evaluation complete. Metrics: {metrics}")

if __name__ == "__main__":
    evaluate()