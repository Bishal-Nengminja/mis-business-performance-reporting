
import logging
from pathlib import Path
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_FILE = BASE_DIR / "data/raw/sample_-_superstore.csv"

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s"
)

def load_data():
    return pd.read_csv(DATA_FILE)

def profile_dates(df):
    for column in ["Order Date", "Ship Date"]:
        dates = pd.to_datetime(df[column], errors="coerce")
        print(f"\n{column}")
        print("Minimum:", dates.min())
        print("Maximum:", dates.max())
        print("Invalid dates:", dates.isna().sum())

def profile_unique_records(df):
    print("\nUNIQUE RECORDS")
    for column in ["Order ID", "Customer ID", "Product ID"]:
        print(f"{column}: {df[column].nunique()}")

def profile_numeric_data(df):
    columns = ["Sales", "Quantity", "Discount", "Profit"]
    print("\nNUMERIC SUMMARY")
    print(df[columns].describe().round(2))

def profile_categories(df):
    for column in ["Region", "Category", "Segment"]:
        print(f"\n{column} distribution")
        print(df[column].value_counts())

def main():
    logging.info("Starting dataset profiling")
    df = load_data()
    profile_dates(df)
    profile_unique_records(df)
    profile_numeric_data(df)
    profile_categories(df)
    logging.info("Profiling completed")

if __name__ == "__main__":
    main()
