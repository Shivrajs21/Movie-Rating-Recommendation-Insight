import pandas as pd
from sqlalchemy import create_engine

# MySQL connection details
host = "localhost"
user = "root"
password = "Rutujs%4021"
database = "movies"

# Create SQLAlchemy engine
engine = create_engine(f"mysql+pymysql://{user}:{password}@{host}/{database}")


# -----------------------------
# Function to upload CSV to MySQL
# -----------------------------
def upload_csv_to_mysql(csv_path, table_name):
    print(f"\nUploading {table_name} ...")

    # Read CSV
    df = pd.read_csv(csv_path)

    # Upload data to MySQL
    df.to_sql(table_name, con=engine, if_exists="replace", index=False)

    print(f"{table_name} uploaded successfully!")


# -----------------------------
# File paths (update if needed)
# -----------------------------
movies_path  = r"C:\Users\SHUBHAM\Desktop\DA project\movies.csv"
ratings_path = r"C:\Users\SHUBHAM\Desktop\DA project\ratings.csv"
users_path   = r"C:\Users\SHUBHAM\Desktop\DA project\users.csv"

# -----------------------------
# Upload all CSV files
# -----------------------------
upload_csv_to_mysql(movies_path, "movies")
upload_csv_to_mysql(ratings_path, "ratings")
upload_csv_to_mysql(users_path, "users")

print("\nAll files uploaded successfully!")
