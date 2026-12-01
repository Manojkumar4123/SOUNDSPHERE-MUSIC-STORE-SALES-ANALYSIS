# 🎵 SoundSphere – Music Store Sales Analysis

### End-to-End Data Analytics Project | Excel · MySQL · Python · Power BI

## 📌 Project Overview

**SoundSphere – Music Store Sales Analysis** is an end-to-end Data Analytics project designed to analyze music store sales performance, understand customer purchasing behaviour, identify popular music genres and artists, and discover valuable customer segments.

This project follows a complete data analytics workflow, starting with data preparation and progressing through SQL-based analysis, Python-based RFM customer segmentation, and interactive Power BI dashboard development.

The primary objective is to transform raw transactional data into meaningful business insights that support data-driven decision-making.

## 🎯 Project Objectives

- Analyze overall music store sales performance.
- Identify top-performing music genres and artists.
- Discover the best-selling tracks.
- Analyze monthly and yearly revenue trends.
- Understand customer purchasing behaviour.
- Perform customer segmentation using RFM analysis.
- Develop interactive dashboards to visualize business insights.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, cleaning and preparation |
| MySQL | Database management and SQL analysis |
| Python | RFM analysis and customer segmentation |
| Power BI | Interactive dashboard development |

**Python Libraries:**
- Pandas
- NumPy

## 📂 Dataset Description

The project uses eight operational datasets containing customer, transaction and music catalogue information.

| Table Name | Records | Description |
|---|---:|---|
| Employee | 20 | Employee information |
| Genre | 20 | Music genre details |
| Artist | 300 | Artist information |
| Album | 500 | Album details |
| Track | 3,000 | Music track information |
| Customer | 1,000 | Customer information |
| Invoice | 2,000 | Sales transaction details |
| InvoiceLine | 6,000 | Individual purchased tracks |
| **Total** | **12,840** | **8 source tables** |

A separate RFM dataset was generated containing **862 customers with purchase history**.

## 🔄 Project Workflow

The project follows a structured end-to-end data analytics process:

1. **Data Preparation – Excel**
   - Reviewed source CSV files.
   - Checked missing values and duplicate records.
   - Performed data preparation and lookup-based enrichment.
   - Prepared datasets for database import.

2. **Database Development & SQL Analysis – MySQL**
   - Created the `soundsphere` database.
   - Imported all eight datasets.
   - Established primary-key and foreign-key relationships.
   - Performed joins, aggregations and business analysis.
   - Analyzed revenue, genres, artists, tracks and customer purchases.

3. **Customer Segmentation – Python**
   - Loaded customer-level transaction data.
   - Calculated Recency, Frequency and Monetary values.
   - Applied RFM scoring.
   - Classified customers into meaningful segments.
   - Exported the final segmented customer dataset.

4. **Dashboard Development – Power BI**
   - Imported the analyzed datasets.
   - Created data model relationships.
   - Developed DAX measures.
   - Designed three interactive dashboard pages.
   - Added visualizations and slicers for business analysis.

## 📊 SQL Analysis

SQL was used to answer important business questions.

**Key analysis areas:**

- Overall sales performance.
- Total revenue and invoice analysis.
- Revenue by music genre.
- Top-performing artists.
- Best-selling tracks.
- Monthly and yearly revenue trends.
- Customer purchase frequency and spending analysis.

**Key SQL Results:**

| Metric | Result |
|---|---:|
| Total Revenue | 8,136.57 |
| Total Invoices | 2,000 |
| Total Customers in Source Table | 1,000 |
| Average Order Value | 4.07 |

### Revenue by Year

| Year | Revenue |
|---|---:|
| 2022 | 2,109.24 |
| 2023 | 2,161.52 |
| 2024 | 1,896.62 |
| 2025 | 1,969.19 |

**Top Revenue-Generating Genres:**

- Jazz – 456.03
- Blues – 454.46
- Metal – 450.03

## 🐍 Python – RFM Customer Segmentation

RFM (Recency, Frequency and Monetary) analysis was implemented using Python to understand customer purchasing behaviour and classify customers based on their transaction history.

**RFM Metrics:**

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How frequently a customer made purchases.
- **Monetary:** Total amount spent by a customer.

### Customer Segments

Customers were classified into six segments using RFM scoring.

| Customer Segment | Customers | Revenue |
|---|---:|---:|
| Champions | 175 | 2,711.78 |
| Loyal Customers | 169 | 2,391.73 |
| Potential Loyalists | 160 | 1,015.64 |
| Hibernating | 197 | 908.41 |
| Others | 96 | 573.81 |
| At Risk | 65 | 535.20 |
| **Total** | **862** | **8,136.57** |

**Key Finding:** Champions generated the highest revenue, contributing 2,711.78, while Hibernating customers represented the largest segment by customer count.

## 📈 Power BI – Interactive Dashboard

A three-page interactive Power BI dashboard was developed to present the sales and customer analytics results.

### Page 1 – Music Store Sales Overview

- Total Revenue
- Total Invoices
- Total Customers
- Average Order Value
- Monthly Revenue Trend
- Yearly Revenue Analysis
- Country, City and Date Slicers

### Page 2 – Genre, Artist & Track Analysis

- Revenue by Genre
- Top 10 Artists by Revenue
- Top 10 Best-Selling Tracks
- Top 5 Artist Revenue Contribution
- Tracks Sold by Genre
- Genre Slicer

### Page 3 – Customer & RFM Analysis

- Total RFM Customers
- RFM Total Revenue
- Average Customer Spending
- Total Purchase Frequency
- Customer Segment Distribution
- Revenue by Customer Segment
- Top 10 Customers by Spending
- Purchase Frequency by Segment
- Customer RFM Details
- Customer Segment Slicer

## 💡 Key Business Insights

1. The selected transaction dataset generated a total revenue of 8,136.57 across 2,000 invoices.
2. The average order value was approximately 4.07.
3. 2023 recorded the highest yearly revenue, with 2,161.52.
4. Jazz, Blues and Metal were among the leading genres by revenue.
5. The RFM analysis identified 862 customers with purchase history.
6. Champions contributed the highest customer-segment revenue of 2,711.78.
7. Loyal Customers generated the second-highest segment revenue of 2,391.73.
8. Hibernating was the largest customer segment, with 197 customers.

## 🏁 Project Outcome

This project demonstrates the practical application of multiple data analytics technologies in a single business case.

It transforms raw music store data into meaningful sales insights, product performance analysis and customer segmentation results.

The final Power BI dashboard provides an interactive reporting solution that helps understand business performance and customer purchasing patterns.

## 🚀 Future Enhancements

- Customer retention and cohort analysis.
- Music recommendation systems based on customer preferences.
- Sales forecasting and revenue prediction.
- Advanced customer behaviour analysis.
- Automated dashboard data refresh.

## 👨‍💻 Author

**E. Manoj Kumar**

**Project:** SoundSphere – Music Store Sales Analysis

**Domain:** Data Analytics

**Technologies:** Excel | MySQL | Python | Power BI

---

⭐ If you find this project interesting, feel free to explore the repository and its analysis.

