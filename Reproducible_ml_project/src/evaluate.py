import pandas as pd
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

    # Predict and Calculate metrics
    preds = model.predict(X_test)
    metrics = {
        "MAE": mean_absolute_error(y_test, preds),
        "MSE": mean_squared_error(y_test, preds),
        "RMSE": np.sqrt(mean_squared_error(y_test, preds)),
        "R2": r2_score(y_test, preds)
    }

    # Save metrics for DVC
    os.makedirs("reports", exist_ok=True)
    with open("reports/metrics.json", "w") as f:
        json.dump(metrics, f, indent=4)

    print(f"Evaluation complete. Metrics saved to reports/metrics.json")

if __name__ == "__main__":
    evaluate()