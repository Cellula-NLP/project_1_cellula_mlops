import pandas as pd
import yaml
import mlflow
import mlflow.sklearn
from sklearn.ensemble import RandomForestRegressor
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
import numpy as np
import joblib
import os
import matplotlib.pyplot as plt


def train():
    with open("config/params.yaml", "r") as f:
        config = yaml.safe_load(f)

    train_df = pd.read_csv("data/processed/train.csv")
    test_df = pd.read_csv("data/processed/test.csv")

    X_train = train_df.drop(columns=['price'])
    y_train = train_df['price']
    X_test = test_df.drop(columns=['price'])
    y_test = test_df['price']

    mlflow.set_experiment("House_Price_Prediction")

    with mlflow.start_run():
        # Log parameters
        mlflow.log_param("model_type", config['model_type'])
        mlflow.log_param("random_seed", config['random_seed'])

        # Initialize Model
        if config['model_type'] == "RandomForest":
            mlflow.log_param("n_estimators", config['model']['n_estimators'])
            mlflow.log_param("max_depth", config['model']['max_depth'])
            model = RandomForestRegressor(
                n_estimators=config['model']['n_estimators'],
                max_depth=config['model']['max_depth'],
                random_state=config['random_seed']
            )
        else:
            model = LinearRegression()

        print(f"Training {config['model_type']}...")
        model.fit(X_train, y_train)

        # Calculate metrics
        preds = model.predict(X_test)
        metrics = {
            "MAE": mean_absolute_error(y_test, preds),
            "MSE": mean_squared_error(y_test, preds),
            "RMSE": np.sqrt(mean_squared_error(y_test, preds)),
            "R2": r2_score(y_test, preds)
        }
        mlflow.log_metrics(metrics)
        print(f"Metrics logged: {metrics}")

        # PLOTTING
        os.makedirs("reports", exist_ok=True)

        # Actual vs Predicted Plot
        plt.figure(figsize=(8, 6))
        plt.scatter(y_test, preds, alpha=0.5)
        plt.plot([y_test.min(), y_test.max()], [y_test.min(), y_test.max()], 'r--', lw=2)
        plt.xlabel("Actual Price")
        plt.ylabel("Predicted Price")
        plt.title("Actual vs Predicted Prices")
        plot_path = "reports/predictions_plot.png"
        plt.savefig(plot_path)
        plt.close()

        # Log the plot to MLflow
        mlflow.log_artifact(plot_path, artifact_path="plots")

        # Save model locally
        os.makedirs("models", exist_ok=True)
        joblib.dump(model, "models/model.pkl")

        # Log model to MLflow
        trusted_types = ["sklearn.tree._tree.Tree"] if config['model_type'] == "RandomForest" else []
        mlflow.sklearn.log_model(
            sk_model=model,
            name="model",
            skops_trusted_types=trusted_types
        )


if __name__ == "__main__":
    train()