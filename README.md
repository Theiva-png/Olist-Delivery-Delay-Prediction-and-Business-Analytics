# E-Commerce Delivery Delay Prediction and Business Analytics

## Project Overview
An end-to-end data analytics and machine learning project that analyzes e-commerce delivery performance, identifies factors associated with delivery delays, and provides business insights through an interactive Power BI dashboard.

## Problem Statement
Delivery delays can affect customer satisfaction and business performance. This project analyzes historical e-commerce orders to understand delivery patterns and predict whether an order will be delivered late.

## Dataset
- Dataset: Olist Delivery Risk Dataset
- Source: Hugging Face – `samuelalex37/olist-delivery-risk-data`
- Records: 96,470 orders
- Features: 53 columns
- Target variable: `is_late` (0 = On-Time, 1 = Late)

## Technologies Used
- Python
- Pandas, NumPy
- Matplotlib, Seaborn
- Scikit-learn
- MySQL
- Power BI
- Jupyter Notebook

## Project Workflow
1. Data Understanding and Exploration
2. Data Cleaning and Preprocessing
3. Exploratory Data Analysis (EDA)
4. Machine Learning Model Development
5. SQL-Based Business Analysis
6. MySQL–Python Integration
7. Interactive Power BI Dashboard

## Machine Learning
Developed and evaluated three classification models:
- Logistic Regression
- Decision Tree
- Random Forest

**Random Forest Performance:**
- Accuracy: 86.45%
- Precision: 30.07%
- Recall: 50.61%
- F1-Score: 37.72%

A recall-focused threshold of 0.40 was also evaluated to identify more potentially delayed orders.

## Business Analysis
Performed SQL analysis to investigate:
- Overall delivery performance
- Monthly delivery trends
- Customer and seller state performance
- Delivery distance and delay patterns
- Payment methods and product categories
- Order value and freight analysis

## Power BI Dashboard
Created an interactive dashboard to visualize delivery performance, order distribution, and important business KPIs.
### Dashboard Preview

![Olist E-Commerce Delivery Performance Dashboard](dashboard/dashboard_preview.png)


## Key Findings
- 8.11% of orders were classified as late.
- Average delay among late orders was approximately 9.55 days.
- Delivery distance showed an association with late delivery rates.
- Delivery performance varied across customer and seller states.

## Business Recommendations
- Monitor regions with higher late-delivery percentages.
- Review long-distance delivery operations.
- Track delivery performance through regular KPI dashboards.
- Use prediction scores to prioritize potentially delayed orders for monitoring.

## Project Limitations
- The dataset contains delivered orders from 2016–2018.
- The model predicts delay among these delivered orders, not whether an order will eventually be delivered.
- Model performance is affected by class imbalance.
- Observed relationships do not necessarily indicate causation.

## Future Improvements
- Experiment with additional classification algorithms.
- Improve model precision and recall.
- Develop a deployment interface for delivery-risk predictions.
- Incorporate more recent delivery data.

## Author
Theiva A

**Note:** Dataset usage is subject to its CC BY-NC-SA 4.0 license. Please review the license terms before redistribution.