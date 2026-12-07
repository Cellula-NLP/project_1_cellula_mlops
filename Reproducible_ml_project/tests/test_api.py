from fastapi.testclient import TestClient
from app import app

client = TestClient(app)

def test_read_main():
    """Test the home endpoint."""
    response = client.get("/")
    assert response.status_code == 200
    assert "message" in response.json()

def test_predict_valid_input():
    """Test the prediction endpoint with valid input."""
    valid_payload = {
        "bedrooms": 3.0, "bathrooms": 2.0, "sqft_living": 1500.0,
        "sqft_lot": 5000.0, "floors": 1.0, "waterfront": 0,
        "view": 0, "condition": 3, "sqft_above": 1500.0,
        "sqft_basement": 0.0, "yr_built": 1990, "yr_renovated": 0
    }
    response = client.post("/predict", json=valid_payload)
    assert response.status_code == 200
    assert "prediction" in response.json()

def test_predict_invalid_input():
    """Test the prediction endpoint with missing/invalid input."""
    invalid_payload = {
        "bedrooms": "three", # Invalid type (string instead of float)
        "bathrooms": 2.0
        # Missing many required fields
    }
    response = client.post("/predict", json=invalid_payload)
    # FastAPI Pydantic validation will catch this and return 422
    assert response.status_code == 422