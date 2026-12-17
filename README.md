# Retail Sales Performance Analysis

**Tools:** Microsoft Power BI, Power Query, DAX and CSV

## Project Overview

This project focuses on the analysis of retail sales data for a fictional South African retail business. The objective is to examine sales performance, profitability and product performance across different regions and sales channels.

The analysis demonstrates fundamental data preparation, data cleaning and analytical techniques used to support business reporting and decision-making.

## Business Objectives

The project explores the following business questions:

1. What is the overall revenue and profit generated?
2. Which product categories contribute the most to revenue?
3. Which regions generate the highest sales?
4. How does sales performance change over time?
5. How do online and in-store sales compare?

## Dataset Description

The dataset contains 180 retail sales records covering the 2025 calendar year.

It includes the following information:

- Order identification and transaction dates.
- Product names and categories.
- Sales regions.
- Sales channels.
- Quantities sold.
- Unit selling prices and costs.

The dataset is synthetically generated for analytical and educational purposes. All monetary values are expressed in South African Rand (ZAR).

## Data Preparation and Cleaning

The raw dataset was prepared for analysis through the following processes:

- Standardisation of text values, including spacing and capitalisation.
- Identification and removal of duplicate order records.
- Correction of inconsistent data types.
- Identification and treatment of missing values.
- Standardisation of date formats.
- Calculation of revenue, cost, profit and profit margin.

Both the original and cleaned datasets are included to demonstrate the data preparation process.

## Key Performance Indicators

The analysis focuses on the following measures:

| Metric | Description |
|---|---|
| Total Revenue | Total sales generated |
| Total Profit | Revenue less total costs |
| Units Sold | Total quantity of products sold |
| Number of Orders | Distinct number of transactions |
| Profit Margin | Profit expressed as a percentage of revenue |
| Average Order Value | Average revenue generated per order |

## Repository Structure

```text
retail-sales-performance-analysis/
│
├── data/
│   ├── retail_sales_raw.csv
│   ├── retail_sales_clean.csv
│   ├── data_dictionary.csv
│   └── project_summary.txt
│
├── power_bi/
│   ├── measures.dax
│   └── power_query_example.pq
│
├── images/
│   └── monthly_revenue_reference.png
│
└── README.md
```

## Tools and Technologies

- **Microsoft Power BI:** Data analysis and visualisation.
- **Power Query:** Data cleaning and transformation.
- **DAX:** Creation of analytical measures.
- **CSV:** Data storage and preparation.

## Project Scope and Limitations

This project uses a relatively small synthetic dataset and focuses on fundamental retail sales analysis. The dataset covers one calendar year and does not contain customer-level information.

The project provides a practical demonstration of introductory data analytics concepts, including data quality assessment, transformation and the calculation of business performance indicators.
