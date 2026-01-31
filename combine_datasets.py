import pandas as pd
import sqlite3
import json
import os
import re

# Paths
base_dir = r"c:/Users/KAVIYARASU S/Downloads/final_food_delivery_dataset"
orders_path = os.path.join(base_dir, "orders.csv")
users_path = os.path.join(base_dir, "users.json")
restaurants_path = os.path.join(base_dir, "restaurants.sql")
output_path = os.path.join(base_dir, "final_food_delivery_dataset.csv")

def load_data():
    print("Step 1: Loading CSV Data (Orders)...")
    df_orders = pd.read_csv(orders_path)
    print(f"Loaded {len(df_orders)} orders.")
    
    print("Step 2: Loading JSON Data (Users)...")
    with open(users_path, 'r') as f:
        users_data = json.load(f)
    df_users = pd.DataFrame(users_data)
    print(f"Loaded {len(df_users)} users.")

    print("Step 3: Loading SQL Data (Restaurants)...")
    # Parse SQL file to extract data using an in-memory database
    conn = sqlite3.connect(':memory:')
    cursor = conn.cursor()
    
    with open(restaurants_path, 'r') as f:
        sql_script = f.read()
    
    # Execute the SQL script
    # Note: If the script uses specific DB dialects not supported by sqlite, this might fail.
    # But usually these hacking datasets use standard SQL or simple INSERTs.
    cursor.executescript(sql_script)
    conn.commit()
    
    df_restaurants = pd.read_sql("SELECT * FROM restaurants", conn)
    conn.close()
    print(f"Loaded {len(df_restaurants)} restaurants.")
    
    return df_orders, df_users, df_restaurants

def process_data(df_orders, df_users, df_restaurants):
    print("Step 4: Merging the Data...")
    
    # Standardize Date Format to YYYY-MM-DD for SQL compatibility
    df_orders['order_date'] = pd.to_datetime(df_orders['order_date'], dayfirst=True).dt.strftime('%Y-%m-%d')

    # 1. Merge Orders with Users on user_id
    # Left join to retain all orders
    df_merged_1 = pd.merge(df_orders, df_users, on='user_id', how='left')
    
    # 2. Merge with Restaurants on restaurant_id
    # Note: Both dataframes have 'restaurant_name'. 
    # df_orders has it (from transaction). df_restaurants has it (master data).
    # We will rename or suffix them. Pandas does this automatically (_x, _y).
    # Let's specify suffixes to be clear: _txn (transaction), _master (master data)
    df_final = pd.merge(df_merged_1, df_restaurants, on='restaurant_id', how='left', suffixes=('_txn', '_master'))
    
    return df_final

def main():
    try:
        df_orders, df_users, df_restaurants = load_data()
        df_final = process_data(df_orders, df_users, df_restaurants)
        
        print("Step 5: Creating Final Dataset...")
        df_final.to_csv(output_path, index=False)
        print(f"Successfully created: {output_path}")
        print(f"Final Dataset Shape: {df_final.shape}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()
