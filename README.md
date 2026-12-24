# atlas-shipment-solutions
A SQL and data analytics portfolio project exploring international shipment arrival performance.
Atlas Shipment Solutions – Shipment Arrival Performance Analysis

## Project Overview

Atlas Shipment Solutions is a fictional international freight and logistics company created for this data analytics portfolio project.

The project investigates shipment arrival performance using SQL and data visualisation techniques. It focuses on identifying changes in late-arrival performance, comparing shipping-line and route performance, and assessing the potential impact of operational disruptions.

The objective was to transform raw shipment data into meaningful business insights and practical recommendations.

## Business Problem

The business wanted to understand whether shipment arrival performance had deteriorated over time and identify areas requiring further investigation.

The analysis compares two reporting periods:

- Baseline period: 1 December 2025 – 30 April 2026

- Comparison period: 1 May 2026 – 30 September 2026

A shipment was classified as late when its actual arrival was at least three days after its scheduled arrival.

## Dataset Overview

The project uses a fictional logistics dataset containing six primary tables:

- Shipping lines

- Vessels

- Ports

- Customers

- Shipments

- Vessel calls

The dataset includes 1,000 shipment records and 3,000 vessel-call records.

All data was created for this portfolio project and does not contain real company or customer information.

## Tools and Technologies

- SQLite: Data querying and analysis.

- DB Browser for SQLite: Database management and SQL execution.

- Google Sheets: Data visualisation and chart creation.

- Google Docs: Business case study documentation.

## SQL Analysis

Seven SQL scripts were developed to support the analysis:

1. Data validation

2. Data preparation verification

3. Overall shipment performance

4. Monthly arrival performance trends

5. Shipping-line performance comparison

6. Route arrival performance

7. Combined disruption scenario analysis

SQL techniques included filtering, joins, aggregations, conditional logic, Common Table Expressions (CTEs), date calculations and percentage-based KPI calculations.

## Key Findings

The analysis identified several important changes in shipment arrival performance:

- The overall late-arrival rate increased from 18.03% to 30.36%, a deterioration of 12.33 percentage points.

- Monthly late-arrival performance remained consistently high throughout the comparison period.

- Northstar Maritime experienced the largest deterioration among the five shipping lines, increasing by 20.54 percentage points.

- Continental Freight Lines recorded the highest comparison-period late-arrival rate at 50%.

- Seven of the eight analysed routes experienced a deterioration in late-arrival performance.

- A hypothetical combined disruption scenario increased the late-arrival rate from 30.36% to 33.73%.

## Data Visualisations

 Five visualisations were created to communicate the analytical findings:

1. Overall shipment arrival performance

2. Monthly late-shipment trend

3. Shipping-line arrival performance comparison

4. Route arrival performance comparison

5. Disruption scenario impact on shipment performance

## Business Recommendations

Based on the findings, the project recommends:

- Prioritising further investigation into underperforming shipping lines and routes.

- Introducing regular performance monitoring to identify deteriorating trends.

- Strengthening disruption preparedness and contingency planning.

- Investigating potential contributing factors before making significant operational changes.

The analysis identifies areas for further investigation rather than assuming a particular factor caused the deterioration.

## Project Deliverables

The repository contains the SQL scripts and supporting project materials used to investigate shipment arrival performance. The accompanying case study documents the methodology, findings, visualisations and business recommendations.

## Conclusion

This project demonstrates how SQL and data visualisation can be used to investigate operational performance, identify trends and translate data into actionable business insights.

It represents a practical application of data analytics within a fictional freight and logistics environment.
