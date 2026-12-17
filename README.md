# Retail Sales Performance Analysis

**Level:** Beginner | **Tools:** Microsoft Power BI, Power Query, Excel/CSV

## Project overview
This self-directed portfolio project analyses a fictional South African retail business's 2025 sales. It explores revenue, profit, units sold, product categories, sales regions and sales channels.

The dataset is synthetic and created for learning and demonstration. It does not represent a real company or actual customer transactions.

## Business questions
1. What are total revenue and total profit?
2. Which product categories generate the most revenue?
3. Which regions contribute the most sales?
4. How do sales change over the months?
5. Which sales channel contributes more revenue?

## Dataset
- `data/retail_sales_raw.csv`: 180 generated rows, including a small number of deliberate data-quality issues for cleaning practice.
- `data/retail_sales_clean.csv`: cleaned and analysis-ready version.
- `data/data_dictionary.csv`: column descriptions and suggested data types.

Currency values are in South African rand (R).

## Data preparation
The raw file contains examples of inconsistent capitalisation and spacing, mixed data types, a missing region, a missing quantity, a differently formatted date and a duplicate order ID.

Cleaning decisions applied in the supplied clean file:
- Standardised text spacing and capitalisation.
- Converted date, quantity and price/cost columns to appropriate types.
- Replaced a missing region with `Unknown` rather than guessing the region.
- Replaced one missing quantity with 1 for this demonstration. In a real project, confirm the business rule with the data owner before imputing values.
- Removed duplicate OrderID records, keeping the first occurrence.
- Calculated Revenue, Cost, Profit and Profit Margin.

**Important:** Review these decisions and explain them in your own words. Alternative choices may be more appropriate in a real business context.

## How to reproduce in Power BI
1. Open Power BI Desktop.
2. Select **Get data > Text/CSV**.
3. Import `data/retail_sales_raw.csv`.
4. Select **Transform Data** to open Power Query.
5. Inspect column quality, distribution and profile.
6. Apply the cleaning steps described above. The example M script is in `power_bi/power_query_example.pq`; update its file path before using it.
7. Select **Close & Apply**.
8. Create the DAX measures in `power_bi/measures.dax`. If your table name differs, update the table references.
9. Build the report page using the suggested layout below.

## Suggested report layout
- KPI cards: Total Revenue, Total Profit, Units Sold, Number of Orders.
- Line chart: Revenue by OrderDate (use month on the axis).
- Bar chart: Revenue by Category.
- Bar or column chart: Revenue by Region.
- Donut chart: Revenue by SalesChannel.
- Slicers: Category, Region and SalesChannel.

Format revenue and profit as South African rand (R). Format Profit Margin % as a percentage.

## DAX measures
See `power_bi/measures.dax` for:
- Total Revenue
- Total Profit
- Units Sold
- Number of Orders
- Profit Margin %
- Average Order Value

## Key interpretation prompts
After building the report, write 3–5 observations based on what your visuals actually show. For example:
- Which category has the highest revenue?
- Does the region with the highest revenue also have the highest profit?
- Are there noticeable monthly peaks or dips?
- Does one channel contribute a larger share of revenue?

Do not copy example claims without checking the report. The values are generated and your findings should come from your own Power BI results.

## Limitations
- Synthetic data, not real business data.
- Only 180 generated records.
- No customer-level analysis.
- The missing-value and duplicate-handling rules are simplified for a beginner exercise.
- The dataset covers one calendar year only.

## Suggested GitHub repository description
Beginner Power BI project analysing fictional retail sales data, including Power Query data cleaning, DAX measures and an interactive sales performance dashboard.

## Suggested resume/portfolio wording
**Retail Sales Performance Analysis | Power BI, Power Query, DAX**
- Prepared and cleaned a small retail sales dataset by standardising fields, correcting data types and addressing duplicate and missing records.
- Developed basic DAX measures to analyse revenue, profit, sales volume and order value.
- Designed an interactive report to explore sales performance by product category, region, channel and month.

Only use the resume wording once you have completed and checked the Power BI report yourself. Be prepared to explain the dataset's synthetic nature and the decisions you made.
