# Customer Churn Analysis & Retention Analytics

## Project Overview

This project analyzes customer churn data for a telecom business to understand why customers leave and identify factors associated with customer retention.

The project uses Excel, SQL, Python (Pandas), and Power BI for data cleaning, analysis, visualization, and business insights. It also includes a Gemini API-powered chatbot prototype that allows users to ask natural-language questions about the analysis.

## Objectives

- Analyze customer churn and retention rates.
- Identify churn patterns across customer tenure and contract types.
- Understand the major reasons behind customer churn.
- Explore customer feedback and satisfaction.
- Analyze revenue associated with retained and churned customers.
- Build an interactive Power BI dashboard.
- Create an AI chatbot prototype for asking questions about churn insights.

## Tools & Technologies

- **Excel** – Data exploration and analysis
- **SQL** – Data querying and business analysis
- **Python** – Data cleaning and exploratory data analysis using Pandas
- **Power BI** – Interactive dashboard and data visualization
- **Gemini API** – AI chatbot prototype

## Dataset

The dataset contains **5,000 customer records** and includes information such as:

- Customer demographics
- Customer tenure
- Contract type
- Monthly charges
- Customer feedback and satisfaction
- Support issues
- Churn status
- Churn reasons
- Retention offers

## Key Findings

- **Total Customers:** 5,000
- **Churned Customers:** 1,555
- **Retained Customers:** 3,445
- **Churn Rate:** 31.1%
- **Retention Rate:** 68.9%

### Churn by Contract Type

| Contract Type | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Month-to-month | 2,773 | 1,099 | 39.63% |
| One year | 1,213 | 261 | 21.52% |
| Two year | 1,014 | 195 | 19.23% |

Month-to-month customers had the highest churn rate.

### Major Churn Reasons

- Price too high – 382 customers
- Poor network quality – 356 customers
- Competitor offer – 291 customers
- Poor customer support – 245 customers
- Billing/payment issues – 155 customers
- Service not required – 126 customers

### Churn by Tenure

Customers in the first 12 months had a churn rate of **43.71%**, making early customer tenure an important area for retention analysis.

## Power BI Dashboard

The dashboard provides an overview of customer churn and retention metrics, including customer KPIs, contract analysis, tenure patterns, and churn reasons.

![Customer Churn Dashboard](dashboard.jpeg)

## AI Chatbot Prototype

A Gemini API-powered chatbot prototype was developed in Google Colab to answer natural-language questions using the project's churn analysis insights.

The chatbot uses Python and the Gemini API to generate responses based on the analysis context provided to it.

> Note: The chatbot is a prototype and is not currently embedded directly into the Power BI dashboard.

## Project Files

- Cleaned dataset (CSV)
- SQL analysis queries
- Python analysis notebook
- Gemini AI chatbot notebook
- Power BI dashboard screenshot

## Business Recommendations

- Focus retention efforts on month-to-month customers.
- Improve the early customer experience during the first 12 months.
- Investigate pricing concerns and offer suitable plans.
- Address network quality issues.
- Improve customer support and billing processes.
- Monitor customer feedback and satisfaction.

## Conclusion

This project demonstrates the use of data analytics tools to investigate customer churn, identify key business patterns, and communicate insights through an interactive dashboard and AI chatbot prototype.

