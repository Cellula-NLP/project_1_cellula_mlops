import pandas as pd
import yaml
import mlflow
import mlflow.sklearn
from sklearn.ensemble import RandomForestRegressor
import joblib
import os


def train():
    # Load config
    with open("config/params.yaml", "r") as f:
        config = yaml.safe_load(f)

    # Load data
    train_df = pd.read_csv("data/processed/train.csv")
    X_train = train_df.drop(columns=['price'])
    y_train = train_df['price']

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

        # Save model locally (DVC will track this)
        os.makedirs("models", exist_ok=True)
        joblib.dump(model, "models/model.pkl")

        # Log model to MLflow
        mlflow.sklearn.log_model(model, "model")
        print("Model trained and logged to MLflow.")


if __name__ == "__main__":
    train()