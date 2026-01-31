import pandas as pd
import sqlite3
import os

# Configuration
CSV_PATH = 'final_food_delivery_dataset.csv'
SQL_FILE_PATH = 'analysis_queries.sql'

def run_analysis():
    # 1. Load the dataset
    if not os.path.exists(CSV_PATH):
        print(f"Error: Dataset '{CSV_PATH}' not found. Please run combine_datasets.py first.")
        return

    print("Loading dataset into in-memory database...")
    df = pd.read_csv(CSV_PATH)
    
    # Create valid SQLite connection
    conn = sqlite3.connect(':memory:')
    
    # Write dataframe to SQL table
    df.to_sql('final_food_delivery_dataset', conn, index=False)
    
    # 2. Read and execute queries from the SQL file
    if not os.path.exists(SQL_FILE_PATH):
        print(f"Error: SQL file '{SQL_FILE_PATH}' not found.")
        return

    print(f"Reading queries from {SQL_FILE_PATH}...\n")
    
    with open(SQL_FILE_PATH, 'r') as f:
        sql_script = f.read()

    # Split script into individual queries based on semicolon
    # This is a simple splitter; might need robustness for complex scripts but fine here.
    queries = [q.strip() for q in sql_script.split(';') if q.strip()]
    
    cursor = conn.cursor()
    
    for i, query in enumerate(queries, 1):
        # Clean up query for checking checks
        clean_query = '\n'.join([line for line in query.split('\n') if not line.strip().startswith('--')]).strip()
        
        if not clean_query.upper().startswith('SELECT'):
            continue
            
        print(f"--- Executing Query {i} ---")
        # Print a snippet of the query for context (first 2 lines)
        query_lines = query.split('\n')
        snippet = '\n'.join([l for l in query_lines if l.strip()][:4])
        print(snippet) 
        if len(query_lines) > 4: print("...")

        try:
            # Pandas read_sql is great for formatting output
            result = pd.read_sql_query(query, conn)
            print("\nResult:")
            print(result.to_string(index=False))
            print("\n" + "="*50 + "\n")
        except Exception as e:
            print(f"Error executing query: {e}")
            print("-" * 30)

    conn.close()
    print("Analysis complete.")

if __name__ == "__main__":
    run_analysis()
