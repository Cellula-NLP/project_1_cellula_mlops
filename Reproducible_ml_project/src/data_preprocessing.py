import pandas as pd
import yaml
from sklearn.model_selection import train_test_split
import os


class DataPreprocessor:
    def __init__(self, config_path="config/params.yaml"):
        with open(config_path, "r") as f:
            self.config = yaml.safe_load(f)

    def process(self, input_path="data/raw/data.csv", output_dir="data/processed"):
        print("Loading raw data...")
        df = pd.read_csv(input_path)

        # Simple preprocessing: Keep numeric columns, drop text/date columns
        # (e.g., date, street, city, statezip, country)
        cols_to_drop = ['date', 'street', 'city', 'statezip', 'country']
        df = df.drop(columns=[c for c in cols_to_drop if c in df.columns])

        # Drop NaNs for simplicity
        df = df.dropna()

        # Split
        train_df, test_df = train_test_split(
            df,
            test_size=self.config['test_size'],
            random_state=self.config['random_seed']
        )

        # Save
        os.makedirs(output_dir, exist_ok=True)
        train_df.to_csv(f"{output_dir}/train.csv", index=False)
        test_df.to_csv(f"{output_dir}/test.csv", index=False)
        print(f"Data processed and saved to {output_dir}")


if __name__ == "__main__":
    preprocessor = DataPreprocessor()
    preprocessor.process()