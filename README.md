# Food Delivery Dataset Analysis 

## Overview

This project contains a comprehensive analysis of a food delivery ecosystem, simulating a real-world scenario with data spread across transactional records (_Orders_), user demographics (_Users_), and vendor details (_Restaurants_).

The goal of this project was to consolidate disparate data sources—CSV, JSON, and SQL—into a single "Source of Truth" dataset and perform an analytical deep dive to uncover business insights regarding revenue trends, customer behavior, and operational performance.

## Project Structure

- **`combine_datasets.py`**: ETL script that merges the raw data files (`orders.csv`, `users.json`, `restaurants.sql`) into a unified dataset.
- **`run_analysis.py`**: A utility script that loads the final dataset into an in-memory SQL engine and executes the analytical queries.
- **`analysis_queries.sql`**: A collection of optimized SQL queries answering key business questions.
- **`final_food_delivery_dataset.csv`**: The processed, cleaned, and merged dataset ready for analysis.


## Installation & Setup

1. **Clone the repository** (if applicable)

   ```bash
   git clone <repository_url>
   cd <repository_name>
   ```

2. **Install Dependencies**
   Ensure you have Python installed. Install the required libraries using pip:
   ```bash
   pip install -r requirements.txt
   ```

## Usage

### 1. Generate the Dataset

If proper raw files are present, you can regenerate the final dataset by running:

```bash
python combine_datasets.py
```

_Output: `final_food_delivery_dataset.csv`_

### 2. Run the SQL Analysis

To execute the SQL queries and view the analytical results directly in your terminal:

```bash
python run_analysis.py
```

This script acts as a bridge, querying the `.csv` file as if it were a SQL database.

## Key Insights Example

- **Top Revenue City**: Chennai dominates in revenue contribution from Gold members.
- **Customer Preferences**: Mexican and Italian cuisines show high engagement and revenue per order.
- **Membership Impact**: Gold members contribute to roughly 50% of the total order volume, highlighting the importance of the loyalty program.

## Requirements

- Python 3.8+
- Pandas

---
