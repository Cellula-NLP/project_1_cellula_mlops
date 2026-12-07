import pytest
import joblib
import os
import pandas as pd


def test_model_exists():
    """Test if the trained model file exists."""
    assert os.path.exists("models/model.pkl"), "Model file is missing. Run DVC."


def test_model_prediction():
    """Test if the model can make a prediction with valid data."""
    model = joblib.load("models/model.pkl")

    # Sample valid input
    sample_data = pd.DataFrame([{
        "bedrooms": 3.0, "bathrooms": 2.0, "sqft_living": 1500.0,
        "sqft_lot": 5000.0, "floors": 1.0, "waterfront": 0,
        "view": 0, "condition": 3, "sqft_above": 1500.0,
        "sqft_basement": 0.0, "yr_built": 1990, "yr_renovated": 0
    }])

    prediction = model.predict(sample_data)
    assert len(prediction) == 1
    assert isinstance(prediction[0], float)