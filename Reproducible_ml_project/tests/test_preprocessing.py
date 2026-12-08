import pandas as pd
import os


def test_processed_data_exists():
    """Check if the DVC pipeline created the processed data files."""
    assert os.path.exists("data/processed/train.csv"), "Train data missing. Run 'dvc repro'."
    assert os.path.exists("data/processed/test.csv"), "Test data missing. Run 'dvc repro'."


def test_processed_data_shape():
    """Verify the processed data is not empty and has the correct columns."""
    train_df = pd.read_csv("data/processed/train.csv")

    # Check that the dataframe is not empty
    assert len(train_df) > 0, "Training data is empty"

    # Check that the target column 'price' is still there
    assert "price" in train_df.columns, "Target column 'price' is missing"