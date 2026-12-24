# Zomato Restaurant Analysis

An end-to-end data analysis project on the Zomato restaurant dataset. It explores restaurant distribution, ratings, cuisines, pricing, customer votes and online delivery to identify business trends and support better restaurant-related decisions.

## Tools Used

- **Python** (Pandas, NumPy, Matplotlib, Seaborn) for data cleaning, EDA and visualizations
- **MySQL** for SQL analysis
- **Power BI** for the interactive dashboard
- **Jupyter Notebook** for Python analysis and automatic report generation

## Dataset

Zomato restaurant dataset containing approximately **9,551 restaurant records and 21 columns**. The dataset includes restaurant names, locations, cuisines, ratings, votes, average cost, price range and online delivery information.

The project also uses a `Country-Code.xlsx` file to add country information to the restaurant dataset.

## Project Files

| **File** | **Description** |
|---|---|
| `Zomato_Analysis.ipynb` | Python notebook: data cleaning, EDA, visualizations, automatic report generation and MySQL connection |
| `Zomato Analysis.sql` | SQL queries for restaurant counts, ratings, cuisines, cities and delivery analysis |
| `Zomato Analysis.pbix` | Power BI dashboard with 6 interactive pages and KPI cards |
| `cleaned_zomato.csv` | Cleaned restaurant dataset |
| `Zomato_Analysis_Report.pdf` | Auto-generated PDF report with executive summary, business insights and charts |
| `Business_Insights_Report.txt` | Business insights and recommendations |
| `Executive_Summary.txt` | Short summary of the project findings |

## What I Did

### 1. Data Cleaning (Python)

- Handled missing values in important columns such as `City`, `Cuisines` and `Rating text`.
- Removed duplicate records.
- Converted rating, votes and cost columns into appropriate numeric formats.
- Standardized text values and column data.
- Merged the restaurant dataset with the country-code dataset.
- Saved the cleaned dataset as `cleaned_zomato.csv`.

### 2. SQL Analysis (MySQL)

Performed SQL analysis to answer business questions such as:

- Total number of restaurants.
- Restaurant distribution by country and city.
- Average restaurant ratings.
- Top-rated restaurants.
- Most popular cuisines.
- Average cost for two by city and currency.
- Restaurants offering online delivery.
- Restaurant distribution by price range.
- Top restaurants based on customer votes.
- City-wise restaurant analysis.

### 3. Exploratory Data Analysis (Python)

Analyzed restaurant data to understand:

- Restaurant distribution across cities and countries.
- Popular cuisines and restaurant types.
- Customer ratings and voting patterns.
- Average cost and price range distribution.
- Online delivery availability.
- Relationship between restaurant ratings and customer votes.

For cuisine analysis, the comma-separated cuisine values were split into individual cuisines before counting.

### 4. Data Visualization

Created 10 visualizations to understand restaurant trends:

1. Top 10 Cities by Restaurant Count
2. Top 10 Popular Cuisines
3. Restaurant Rating Distribution
4. Online vs Offline Delivery Distribution
5. Restaurant Price Range Distribution
6. Rating Text Distribution
7. Top 10 Restaurants by Votes
8. Average Rating by Top 10 Cities
9. Restaurant Cost Distribution
10. Votes vs Rating Scatter Plot

### 5. Automatic Report Generation

The Python notebook automatically generates:

- Cleaned CSV dataset.
- PDF analysis report.
- Business insights report.
- Executive summary.
- Visualization charts.

The PDF report includes key performance indicators, business insights, recommendations and visualizations.

### 6. Power BI Dashboard

Created six interactive dashboard pages:

1. Restaurant Overview
2. City Analysis
3. Cuisine Dashboard
4. Rating Dashboard
5. Cost Analysis
6. Online Delivery Dashboard

**KPI Cards and Metrics:**
- Total Restaurants
- Total Cities
- Total Countries
- Average Restaurant Rating
- Online Delivery Percentage
- Online Delivery Restaurants

Interactive slicers help explore restaurant data by city, country, cuisine, currency and other categories.

## Key Insights

- The dataset contains approximately **9,551 restaurant records** across **141 cities and 15 countries**.
- **New Delhi** is the leading city by restaurant count.
- **North Indian** is among the most frequently listed cuisines.
- The average restaurant rating is approximately **3.44**, excluding unrated restaurants.
- Approximately **25.66%** of restaurants with a known online-delivery status offer online delivery.
- Restaurant pricing varies across countries and currencies, so cost comparisons should be performed within the same currency.
- Customer votes help identify restaurants with higher customer engagement.

## Recommendations

- Restaurants can improve customer engagement by focusing on food quality and customer experience.
- Businesses can use popular cuisine trends to identify potential menu opportunities.
- Restaurants without online delivery can evaluate whether adding delivery services would help reach more customers.
- Restaurant owners can use city-wise and price-range analysis to understand local competition.
- Power BI dashboards can help businesses monitor restaurant performance and make data-driven decisions.

## How to Run

1. Download the Zomato dataset and `Country-Code.xlsx` file.
2. Place both files in the same folder as the Jupyter Notebook.
3. Open `Zomato_Analysis.ipynb` and run all cells.
4. The notebook generates the cleaned dataset, visualizations and automatic reports.
5. Create a MySQL database named `zomato_db` and import the cleaned dataset.
6. Run `Zomato Analysis.sql` in MySQL.
7. Open `Zomato Analysis.pbix` in Power BI Desktop to explore the interactive dashboard.

## Author

Vaibhav Anil Dokhale
