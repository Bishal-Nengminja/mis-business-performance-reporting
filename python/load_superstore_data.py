
import os
import logging
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_FILE = BASE_DIR / "data/raw/sample_-_superstore.csv"

LOCATION_COLUMNS = [
    "Country/Region",
    "City",
    "State/Province",
    "Postal Code",
    "Region"
]

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s"
)


def get_engine():
    database_url = os.getenv("DATABASE_URL")

    if not database_url:
        raise ValueError("DATABASE_URL secret is not configured")

    return create_engine(database_url, pool_pre_ping=True)


def load_csv():
    if not DATA_FILE.exists():
        raise FileNotFoundError(DATA_FILE)

    df = pd.read_csv(DATA_FILE)

    logging.info("CSV loaded: %s rows", len(df))
    return df


def prepare_data(df):
    df = df.copy()

    df["Order Date"] = pd.to_datetime(
        df["Order Date"], errors="raise"
    ).dt.date

    df["Ship Date"] = pd.to_datetime(
        df["Ship Date"], errors="raise"
    ).dt.date

    for column in LOCATION_COLUMNS:
        df[column] = df[column].astype("string").str.strip()

    for column in ["Customer ID", "Customer Name",
                   "Segment", "Product ID", "Category",
                   "Sub-Category", "Product Name"]:
        df[column] = df[column].astype("string").str.strip()

    return df


def check_empty_tables(conn):
    tables = [
        "dim_customer",
        "dim_product",
        "dim_location",
        "fact_sales"
    ]

    for table in tables:
        count = conn.execute(
            text(f"SELECT COUNT(*) FROM {table}")
        ).scalar_one()

        if count > 0:
            raise RuntimeError(
                f"{table} is not empty. "
                "Import stopped to prevent duplicate records."
            )


def insert_dimensions(df, conn):

    customers = (
        df[["Customer ID", "Customer Name", "Segment"]]
        .drop_duplicates(subset=["Customer ID"])
        .rename(columns={
            "Customer ID": "customer_id",
            "Customer Name": "customer_name",
            "Segment": "segment"
        })
    )

    products = (
        df[["Product ID", "Category", "Sub-Category", "Product Name"]]
        .drop_duplicates(subset=["Product ID"])
        .rename(columns={
            "Product ID": "product_id",
            "Category": "category",
            "Sub-Category": "sub_category",
            "Product Name": "product_name"
        })
    )

    locations = (
        df[LOCATION_COLUMNS]
        .drop_duplicates()
        .rename(columns={
            "Country/Region": "country_region",
            "City": "city",
            "State/Province": "state_province",
            "Postal Code": "postal_code",
            "Region": "region"
        })
    )

    customers.to_sql(
        "dim_customer", conn,
        if_exists="append", index=False,
        method="multi", chunksize=500
    )

    products.to_sql(
        "dim_product", conn,
        if_exists="append", index=False,
        method="multi", chunksize=500
    )

    locations.to_sql(
        "dim_location", conn,
        if_exists="append", index=False,
        method="multi", chunksize=500
    )

    logging.info("Dimension tables inserted")


def insert_fact_sales(df, conn):

    location_map = pd.read_sql_query(
        text("""
            SELECT location_id, country_region,
                   city, state_province, postal_code, region
            FROM dim_location
        """),
        conn
    )

    sales = df.merge(
        location_map,
        left_on=LOCATION_COLUMNS,
        right_on=[
            "country_region", "city",
            "state_province", "postal_code", "region"
        ],
        how="left",
        validate="many_to_one"
    )

    if sales["location_id"].isna().any():
        raise ValueError("Some location IDs could not be mapped")

    fact = sales[[
        "Row ID", "Order ID", "Order Date", "Ship Date",
        "Ship Mode", "Customer ID", "Product ID",
        "location_id", "Sales", "Quantity", "Discount", "Profit"
    ]].rename(columns={
        "Row ID": "row_id",
        "Order ID": "order_id",
        "Order Date": "order_date",
        "Ship Date": "ship_date",
        "Ship Mode": "ship_mode",
        "Customer ID": "customer_id",
        "Product ID": "product_id",
        "Sales": "sales",
        "Quantity": "quantity",
        "Discount": "discount",
        "Profit": "profit"
    })

    fact.to_sql(
        "fact_sales", conn,
        if_exists="append", index=False,
        method="multi", chunksize=500
    )

    logging.info("Fact table inserted: %s rows", len(fact))


def verify_data(conn):
    tables = [
        "dim_customer",
        "dim_product",
        "dim_location",
        "fact_sales"
    ]

    print("\n===== DATABASE LOAD SUMMARY =====")

    for table in tables:
        count = conn.execute(
            text(f"SELECT COUNT(*) FROM {table}")
        ).scalar_one()

        print(f"{table}: {count} records")


def main():
    logging.info("Starting Superstore data loading")

    engine = get_engine()
    df = prepare_data(load_csv())

    with engine.begin() as conn:
        check_empty_tables(conn)
        insert_dimensions(df, conn)
        insert_fact_sales(df, conn)
        verify_data(conn)

    logging.info("Data loading completed successfully")


if __name__ == "__main__":
    main()
