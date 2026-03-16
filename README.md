# Sales Data Analysis Project 📊

## Overview
This project involves a comprehensive exploratory data analysis (EDA) of a superstore's sales dataset. The goal of this analysis is to uncover key insights regarding sales trends, product performance, customer segments, and regional profitability. 

This repository serves as a showcase of my skills in **Data Analysis, Python, SQL, and Data Visualization**.

## Tools & Technologies Used
*   **Python:** Used for data manipulation, cleaning, and analysis.
    *   *Libraries:* `pandas`, `matplotlib`, `seaborn`
*   **SQL:** Used for writing complex queries to extract advanced business insights, including CTEs and Window Functions.
*   **Jupyter Notebook:** For interactive code execution and creating a narrative data story.

## Project Structure
*   📁 **`data/`**: Contains the raw sales data (`superstore_sales.csv`).
*   📁 **`notebooks/`**: Contains the main `sales_analysis.ipynb` file where the data cleaning, feature engineering, and visualizations are performed.
*   📁 **`sql/`**: Contains `sales_queries.sql` showcasing advanced SQL queries to solve business problems.
*   📁 **`dashboard/`**: [sales chart](https://github.com/shivani-vishwakarmaa/Sales-Data-Analysis/blob/main/images/sales_chart.png).

## Key Insights Discovered
1.  **Seasonality:** Sales exhibit a strong seasonal spike during November and December, indicating significant holiday shopping behavior.
2.  **Top Categories:** The **Technology** and **Furniture** categories generate the vast majority of total revenue.
3.  **Key Markets:** Geographically, **California** and **New York** are the dominant markets, drastically outperforming other states.

## Advanced SQL Techniques Demonstrated
The `sql/sales_queries.sql` file demonstrates proficiency in:
*   **Window Functions:** Using `RANK()` to identify top-selling products partitioned by region.
*   **Common Table Expressions (CTEs):** Used to calculate complex metrics like month-over-month (MoM) sales growth percentages.
*   **Aggregations & Grouping:** Calculating total profits per customer to identify the top 5 most valuable clients.

## How to Run This Project
1. Clone the repository.
2. Navigate to the `notebooks/` directory and open `sales_analysis.ipynb` using Jupyter Notebook or JupyterLab.
3. Ensure you have the required libraries installed (`pip install pandas matplotlib seaborn`).
4. Run the cells sequentially to reproduce the analysis.

## Future Plans
*   Build an interactive dashboard using Tableau or PowerBI to allow non-technical stakeholders to explore the data.
*   Perform deeper predictive analysis (e.g., forecasting next quarter's sales using time-series modeling).

---
*Created by Shivani* | *Data Analyst Portfolio*
