# Supply Chain & Inventory Analysis

## 📌 Project Overview

An internship project that analyzes supply chain data to understand product profitability, inventory levels, supplier performance and delivery delays, and how they affect revenue.

The project combines **SQL analysis (MySQL)** with an interactive **Power BI dashboard**, with Excel used for data cleaning and preparation.

> **Dataset:** Provided as part of the internship.

## 🎯 Business Questions

1. Which products are frequently out of stock?
2. Which suppliers have the highest delivery delays?
3. Which products generate the highest profit?
4. How can inventory be optimized?
5. What is the impact of delivery delays on sales?

## 🛠️ Tools & Technologies

* **Excel**: Data cleaning and checking
* **SQL (MySQL)**: Business queries and analysis
* **Power Query**: Data transformation in Power BI
* **DAX**: Measures and KPIs
* **Power BI**: Interactive dashboard

## 🧹 Data Preparation

* Removed duplicate records
* Handled missing values
* Converted date columns to the correct date format
* Made sure numeric columns were formatted correctly
* Checked for negative or incorrect stock values

## 📊 Dashboard

![Supply Chain & Inventory Dashboard](Dashboard.png)

**KPIs shown on the dashboard:**

| Metric | Value |
|---|---|
| Total Revenue | $3.08bn |
| Total Profit | $612.92M |
| Total Units Sold | 2.22M |
| Average Shipping Days | 5.5 |

**Visuals:** Top Products by Revenue, Inventory Status, Supplier Performance, Delivery Status.

**Filters:** Year, Category, Status and Warehouse Location.

**How metrics are calculated:**

* Revenue = Units Sold × Selling Price
* Profit = Selling Price − Purchase Cost
* Delivery status: 1–4 days = Early, 5–6 days = On Time, more than that = Delayed

## 💡 Key Insights

* **Overall performance:** The business made **$3.08bn in revenue and $612.92M in profit**, a margin of about **20%**, across 15,000 orders and 2.22M units sold.
* **Out-of-stock products:** Out-of-stock cases are very rare, only **32 records (about 0.2%)**. The real issue is that **2,983 items (19.9%) are flagged Reorder Required**. Total stock (3.76M units) is about **2.5x** the total reorder level (1.5M units), so stock is high overall but unevenly spread across products.
* **Supplier delays:** **Supplier E** has the most delayed orders (1,224), followed by **Supplier B** (1,206) and **Supplier A** (1,204). Delay rates are very close for all suppliers (39.5% to 41.4%), so delays are a company-wide problem, not caused by one supplier.
* **Highest-profit products:** **Camera** ($67.29M) and **Laptop** ($62.30M) earn the most profit, while Shoes and Phone earn the least. Camera also leads in revenue ($334M). Electronics and Home Appliances together give about **81%** of profit, and margins are about 20% in every category, so profit follows sales volume, not pricing.
* **Inventory optimization:**
  * Restock Reorder Required items first, starting with Camera, Tablet, AC and Laptop (largest gaps, highest sales).
  * Move surplus stock to short items before buying more.
  * Add a safety buffer to reorder levels, because about 40% of deliveries run late.
  * Limit purchases of low-profit, slower products like Shoes.
* **Impact of delivery delays:** Of 15,000 orders, **6,009 (40%) were delayed**, 5,989 (40%) were early and 3,002 (20%) were on time. Delayed orders carry about **$1.23bn**, roughly 40% of revenue. Margin stays near 20% in every group, so there is no visible profit loss, but a large share of revenue is at risk from customer dissatisfaction and lost repeat business.

*There is no cancellation or return data, so the delay impact is "revenue at risk," not confirmed lost sales.*

More detail is in the `Documentation` folder.

## 🔎 SQL Analysis

The SQL file in the `SQL` folder answers the business questions above using MySQL queries, covering:

* Total units sold, revenue and profit
* Average shipping time
* Stock available vs units sold
* Overstock and understock products (overstock = total stock above 2x the reorder level)
* Supplier performance and delayed orders
* Delivery status and revenue by delivery status
* Highest- and lowest-profit products

## 📁 Repository Structure

```text
Supply-Chain-Inventory-Analysis/
│
├── README.md
├── Dashboard.png
├── Excel/            # Excel files
├── SQL/              # CSV files and the SQL analysis file
├── PowerBI/          # Power BI dashboard (.pbix)
└── Documentation/    # Summary of insights
```

## ▶️ How to Open

1. **Dashboard:** Open the `.pbix` file in the `PowerBI` folder using Power BI Desktop.
2. **SQL analysis:** Open the `.sql` file in the `SQL` folder with MySQL Workbench. The CSV files in the same folder hold the data.
3. **Insights:** Read the file in the `Documentation` folder.

## 📈 What I Learned

* Cleaning supply chain data and checking for incorrect stock values
* Writing MySQL queries for inventory, supplier and delivery analysis
* Building DAX measures and status categories in Power BI
* Separating a company-wide problem (delays) from a single-supplier problem

## 👤 Author

**Shubham Kumar Sharma**
BCA Final-Year Student | Aspiring Data Analyst