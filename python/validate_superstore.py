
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
    df = pd.read_csv(DATA_FILE)
    df["Order Date"] = pd.to_datetime(df["Order Date"], errors="coerce")
    df["Ship Date"] = pd.to_datetime(df["Ship Date"], errors="coerce")
    return df

def validate_dates(df):
    print("\n===== DATE VALIDATION =====")

    print(
        "Ship date before order date:",
        (df["Ship Date"] < df["Order Date"]).sum()
    )

    today = pd.Timestamp.today().normalize()

    print(
        "Future order dates:",
        (df["Order Date"] > today).sum()
    )

    print(
        "Future ship dates:",
        (df["Ship Date"] > today).sum()
    )

def validate_numeric_fields(df):
    print("\n===== NUMERIC VALIDATION =====")

    print("Negative sales:", (df["Sales"] < 0).sum())
    print("Zero or negative quantity:", (df["Quantity"] <= 0).sum())
    print(
        "Discount outside 0-1:",
        ((df["Discount"] < 0) | (df["Discount"] > 1)).sum()
    )

    print("Negative profit:", (df["Profit"] < 0).sum())

def validate_identifiers(df):
    print("\n===== IDENTIFIER VALIDATION =====")

    print("Duplicate Row ID:", df["Row ID"].duplicated().sum())
    print("Blank Order ID:", df["Order ID"].isna().sum())
    print("Blank Customer ID:", df["Customer ID"].isna().sum())
    print("Blank Product ID:", df["Product ID"].isna().sum())

def main():
    logging.info("Starting business rule validation")

    df = load_data()

    validate_dates(df)
    validate_numeric_fields(df)
    validate_identifiers(df)

    logging.info("Business rule validation completed")

if __name__ == "__main__":
    main()
