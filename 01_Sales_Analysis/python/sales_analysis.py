import pandas as pd

# 1. Load sales data

df = pd.read_csv("01_Sales_Analysis/data/sales_data.csv")

# 2. Cleaning data

print("========== FIRST 5 ROWS ==========")
print(df.head())

print("\n========== DATASET SHAPE ==========")
print(df.shape)

print("\n========== COLUMN NAMES ==========")
print(df.columns.tolist())

print("\n========== DATA TYPES ==========")
print(df.dtypes)

print("\n========== MISSING VALUES ==========")
print(df.isnull().sum())

print("\n========== DUPLICATE ROWS ==========")
print("Duplicate rows:", df.duplicated().sum())

print("\n========== STATISTICAL SUMMARY ==========")
print(df.describe())

#3. Sales KPIs
total_revenue = df['Total Revenue'].sum()
total_cost = df['Total Cost'].sum()
total_profit = df['Total Profit'].sum()
total_unit_cost = df['Unit Cost'].sum()
total_orders = df["Order ID"].nunique()

profit_margin = (total_profit / total_revenue) * 100
average_order_value = total_revenue / total_orders

print("\n========== SALES KPIs ==========")
print(f"Total Revenue: ${total_revenue:,.2f}")
print(f"Total Cost: ${total_cost:,.2f}")
print(f"Total Profit: ${total_profit:,.2f}")
print(f"Total Unit Cost: ${total_unit_cost:,.2f}")
print(f"Total Orders: {total_orders}")
print(f"Profit Margin: {profit_margin:.2f}%")
print(f"Average Order Value: ${average_order_value:,.2f}")

#4. Region-wise sales analysis
region_sales = (
    df.groupby("Region")
      .agg(
          Revenue=("Total Revenue", "sum"),
          Profit=("Total Profit", "sum"),
          Units_Sold=("Units Sold", "sum"),
          Orders=("Order ID", "nunique")
      )
      .sort_values("Revenue", ascending=False)
)
region_sales[["Revenue", "Profit"]] = region_sales[["Revenue", "Profit"]].round(0)
print("\n========== SALES BY REGION ==========")
print(region_sales)

# 5. SALES BY COUNTRY

country_sales = (
    df.groupby("Country")
    .agg(
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
        Units_Sold = ("Units Sold", "sum"),
        Orders = ("Order ID", "nunique"),
    )
    .sort_values("Revenue", ascending=False)
)
print("\n========== TOP 10 COUNTRIES BY REVENUE ==========")
print(country_sales.head(10))

# 6. SALES BY PRODUCT CATEGORY
product_category_sales = (
    df.groupby("Item Type")
    .agg(
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
        Units_Sold = ("Units Sold", "sum"),
        Orders = ("Order ID", "nunique"),
    )
    .sort_values("Revenue", ascending=False)
)
product_category_sales[["Revenue", "Profit"]] = product_category_sales[["Revenue", "Profit"]].round(0)
print("\n========== SALES BY PRODUCT CATEGORY ==========")
print(product_category_sales)

# 7. SALES BY SALES CHANNEL
sales_channel_sales = (
    df.groupby("Sales Channel")
    .agg(
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
        Units_Sold = ("Units Sold", "sum"),
        Orders = ("Order ID", "nunique"),
    )
    .sort_values("Revenue", ascending=False)
)
sales_channel_sales[["Revenue", "Profit"]] = sales_channel_sales[["Revenue", "Profit"]].round(0)
print("\n========== SALES BY SALES CHANNEL ==========")
print(sales_channel_sales)  

# 8. Monthly sales trend
df['Order Date'] = pd.to_datetime(df['Order Date'])
monthly_sales = (
    df.groupby(df['Order Date'].dt.to_period('M'))
    .agg(
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
        Units_Sold = ("Units Sold", "sum"),
        Orders = ("Order ID", "nunique"),
    )
    .sort_values("Revenue", ascending=False)
)
monthly_sales[["Revenue", "Profit"]] = monthly_sales[["Revenue", "Profit"]].round(0)
print("\n========== MONTHLY SALES TREND ==========")
print(monthly_sales)

# 9. Yearly sales trend
yearly_sales = (
    df.groupby(df['Order Date'].dt.to_period('Y'))
    .agg(
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
        Units_Sold = ("Units Sold", "sum"),
        Orders = ("Order ID", "nunique"),
    )
    .sort_values("Revenue", ascending=False)
)
yearly_sales[["Revenue", "Profit"]] = yearly_sales[["Revenue", "Profit"]].round(0)
print("\n========== YEARLY SALES TREND ==========")
print(yearly_sales)

# 10.Profit Margin by item type
Profitability = (
    df.groupby("Item Type")
    .agg(       
        Revenue = ("Total Revenue", "sum"),
        Profit = ("Total Profit", "sum"),
    )
)
Profitability["Profit Margin"] = (Profitability["Profit"] / Profitability["Revenue"]) * 100
Profitability = Profitability.sort_values("Profit Margin", ascending=False)
Profitability["Revenue"] = Profitability["Revenue"].round(0)
Profitability[["Profit", "Profit Margin"]] = Profitability[["Profit", "Profit Margin"]].round(2)
print("\n========== PROFIT MARGIN BY ITEM TYPE ==========")
print(Profitability)

# 11. Revenue by Region (chart)
import matplotlib.pyplot as plt

region_revenue = (
    df.groupby("Region")["Total Revenue"]
      .sum()
      .sort_values(ascending=False)
)
plt.figure(figsize=(10, 6))

region_revenue.plot(kind="bar")

plt.title("Revenue by Region")
plt.xlabel("Region")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# 12. Revenue by Item Type (chart)
item_type_revenue = (
    df.groupby("Item Type")["Total Revenue"]
      .sum()
      .sort_values(ascending=False)
)
item_type_revenue.plot(kind="bar", figsize=(10, 6))
plt.title("Item type revenue")
plt.xlabel("Item Type")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# 13. Monthly Revenue Trend
monthly_revenue = (
    df.groupby(df['Order Date'].dt.to_period('M'))["Total Revenue"]
      .sum()
      .sort_values(ascending=False)
)
monthly_revenue.plot(kind="line", marker='o', figsize=(10, 6))  
plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# 14.Profit by Item Type (chart)
item_type_profit = (
    df.groupby("Item Type")["Total Profit"]
      .sum()
      .sort_values(ascending=False)
)
item_type_profit.plot(kind="bar", figsize=(10, 6))
plt.title("Profit by Item Type")
plt.xlabel("Item Type")
plt.ylabel("Profit")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

#15. Revenue by sales channel (chart)
sales_channel_revenue = (
    df.groupby("Sales Channel")["Total Revenue"]
      .sum() 
        .sort_values(ascending=False)
)
sales_channel_revenue.plot(kind="bar", figsize=(10, 6))
plt.title("Revenue by Sales Channel")
plt.xlabel("Sales Channel")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# 16. Yearly Revenue Trend
yearly_revenue = (
    df.groupby(df['Order Date'].dt.to_period('Y'))["Total Revenue"]
      .sum()
      .sort_values(ascending=False)
)
yearly_revenue.plot(kind="line", marker='o', figsize=(10, 6))  
plt.title("Yearly Revenue Trend")
plt.xlabel("Year")
plt.ylabel("Revenue")  
plt.xticks(rotation=45)
plt.tight_layout()  
plt.show()

#17. Save Clean Data
df.to_csv("01_Sales_Analysis/data/cleaned_sales_data.csv", index=False) 
print("\n========== CLEANED DATA SAVED ==========")

