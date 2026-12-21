
import logging
from pathlib import Path

import pandas as pd


# ---------------------------------------
# Configuration
# ---------------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent

DATA_FILE = (
    BASE_DIR
    / "data"
    / "raw"
    / "sample_-_superstore.csv"
)

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s"
)


# ---------------------------------------
# Dataset Inspection
# ---------------------------------------

def load_dataset(file_path):
    """Load the original CSV dataset."""

    if not file_path.exists():
        raise FileNotFoundError(
            f"Dataset not found: {file_path}"
        )

    df = pd.read_csv(file_path)

    logging.info("Dataset loaded successfully")

    return df


def inspect_structure(df):
    """Inspect rows, columns and data types."""

    print("\n========== DATASET OVERVIEW ==========")

    print(f"Total rows: {df.shape[0]}")
    print(f"Total columns: {df.shape[1]}")

    print("\n========== COLUMN NAMES ==========")

    for column in df.columns:
        print(column)

    print("\n========== DATA TYPES ==========")

    print(df.dtypes)


def inspect_missing_values(df):
    """Identify missing values."""

    print("\n========== MISSING VALUES ==========")

    missing = df.isnull().sum()

    missing_report = pd.DataFrame({
        "missing_count": missing,
        "missing_percentage": (
            missing / len(df) * 100
        ).round(2)
    })

    print(missing_report)


def inspect_duplicates(df):
    """Check duplicate records."""

    print("\n========== DUPLICATE CHECK ==========")

    print(
        "Duplicate rows:",
        df.duplicated().sum()
    )

    if "Row ID" in df.columns:
        print(
            "Duplicate Row IDs:",
            df["Row ID"].duplicated().sum()
        )


def inspect_sample(df):
    """Display sample records."""

    print("\n========== FIRST 5 RECORDS ==========")

    print(df.head().to_string(index=False))


def main():

    logging.info("Starting Superstore inspection")

    df = load_dataset(DATA_FILE)

    inspect_structure(df)
    inspect_missing_values(df)
    inspect_duplicates(df)
    inspect_sample(df)

    logging.info("Inspection completed")


if __name__ == "__main__":
    main()
