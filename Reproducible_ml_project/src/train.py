import pandas as pd
import yaml
import mlflow
import mlflow.sklearn
from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
import numpy as np
import joblib
import os


def train():
    # Load config
    with open("config/params.yaml", "r") as f:
        config = yaml.safe_load(f)

    # Load data
    train_df = pd.read_csv("data/processed/train.csv")
    test_df = pd.read_csv("data/processed/test.csv")

    X_train = train_df.drop(columns=['price'])
    y_train = train_df['price']
    X_test = test_df.drop(columns=['price'])
    y_test = test_df['price']

    # Initialize MLflow
    mlflow.set_experiment("House_Price_Prediction")

    with mlflow.start_run():
        # Log parameters
        mlflow.log_param("n_estimators", config['model']['n_estimators'])
        mlflow.log_param("max_depth", config['model']['max_depth'])
        mlflow.log_param("random_seed", config['random_seed'])

        # Train model
        print("Training model...")
        model = RandomForestRegressor(
            n_estimators=config['model']['n_estimators'],
            max_depth=config['model']['max_depth'],
            random_state=config['random_seed']
        )
        model.fit(X_train, y_train)

        # Calculate metrics
        preds = model.predict(X_test)
        metrics = {
            "MAE": mean_absolute_error(y_test, preds),
            "MSE": mean_squared_error(y_test, preds),
            "RMSE": np.sqrt(mean_squared_error(y_test, preds)),
            "R2": r2_score(y_test, preds)
        }

        # Log metrics to MLflow
        mlflow.log_metrics(metrics)
        print(f"Metrics logged: {metrics}")

        # Save model locally (DVC will track this)
        os.makedirs("models", exist_ok=True)
        joblib.dump(model, "models/model.pkl")

        # Log model to MLflow
        mlflow.sklearn.log_model(
            sk_model=model,
            name="model",
            skops_trusted_types=["sklearn.tree._tree.Tree"]
        )
        print("Model trained and logged to MLflow.")


if __name__ == "__main__":
    train()