
import pandas as pd
import matplotlib.pyplot as plt

customers = pd.read_csv("DATASET - Matplotlib Machine Test (1).csv")
orders = pd.read_csv("DATASET - Matplotlib Machine Test - orders.csv")
products = pd.read_csv("DATASET - Matplotlib Machine Test - product.csv")

print("Customers:", customers.shape)
print("Orders:", orders.shape)
print("Products:", products.shape)
print("CUSTOMERS")
print(customers.columns.tolist())
display(customers.head())

print("ORDERS")
print(orders.columns.tolist())
display(orders.head())

print("PRODUCTS")
print(products.columns.tolist())
display(products.head())

#step-2:
# Identify relationships between datasets

print("Customers are connected to Orders using Customer_ID")
print("Products are connected to Orders using Product_ID")

print("\nCustomer IDs in Customers:", customers["Customer_ID"].nunique())
print("Customer IDs in Orders:", orders["Customer_ID"].nunique())

print("Product IDs in Products:", products["Product_ID"].nunique())
print("Product IDs in Orders:", orders["Product_ID"].nunique())
print("Customer IDs missing from Customers:")
print(
set(orders["Customer_ID"]) -
set(customers["Customer_ID"])
)

print("\nProduct IDs missing from Products:")
print(
set(orders["Product_ID"]) -
set(products["Product_ID"])
)
# Convert columns to appropriate data types
orders["Order_Date"] = pd.to_datetime(
orders["Order_Date"], errors="coerce"
)

orders["Quantity"] = pd.to_numeric(
orders["Quantity"], errors="coerce"
)

products["Price"] = pd.to_numeric(
products["Price"], errors="coerce"
)

# Remove duplicate records
customers = customers.drop_duplicates()
orders = orders.drop_duplicates()
products = products.drop_duplicates()

# Remove missing or invalid order records
orders = orders.dropna(
subset=[
"Order_ID", "Customer_ID", "Product_ID",
"Quantity", "Order_Date"
]
)

orders = orders[orders["Quantity"] > 0]

# Remove missing or invalid product records
products = products.dropna(
subset=["Product_ID", "Price"]
)

products = products[products["Price"] >= 0]

# Merge Orders with Customers
merged_data = pd.merge(orders,customers,on="Customer_ID",how="left")

# Merge with Products
merged_data = pd.merge(merged_data,products,on="Product_ID",how="left")

# Calculate total sales
merged_data["Total_Sales"] = (merged_data["Quantity"] * merged_data["Price"])

print("Combined dataset shape:", merged_data.shape)
display(merged_data.head())
#step-3:Orders over time:
# Count unique orders per day
orders_per_day = merged_data.groupby(merged_data["Order_Date"].dt.date)["Order_ID"].nunique()

# Create line plot
plt.figure(figsize=(10, 5))

plt.plot(orders_per_day.index,orders_per_day.values,marker="o",color="blue")

plt.title("Orders Over Time")
plt.xlabel("Order Date")
plt.ylabel("Number of Orders")

plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()
plt.show()
#step-4:City-wise customer distribution:
# Count customers in each city
city_counts = customers["City"].value_counts()

# Create bar chart
plt.figure(figsize=(8, 5))

plt.bar(city_counts.index,city_counts.values,color="steelblue")

plt.title("Customer Distribution by City")
plt.xlabel("City")
plt.ylabel("Number of Customers")

plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-5:Product category distribution:no.of products in each category
# Count products in each category
category_counts = products["Category"].value_counts()

# Create bar chart
plt.figure(figsize=(8, 5))

plt.bar(
category_counts.index,
category_counts.values,
color="orange",
edgecolor="black"
)

plt.title("Product Category Distribution")
plt.xlabel("Product Category")
plt.ylabel("Number of Products")

plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-6:Sales by category:
# Calculate total sales for each category
sales_by_category = merged_data.groupby("Category")["Total_Sales"].sum().sort_values(ascending=False)

# Create bar chart
plt.figure(figsize=(8, 5))

plt.bar(
sales_by_category.index,
sales_by_category.values,
color="teal",
edgecolor="black"
)

plt.title("Total Sales by Category")
plt.xlabel("Product Category")
plt.ylabel("Total Sales")

plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-7:Top-performing products:
# Calculate total sales for each product
product_sales = merged_data.groupby("Product_Name")["Total_Sales"].sum().sort_values(ascending=False)

# Select the top 10 products
top_10 = product_sales.head(10)

# Create horizontal bar chart
plt.figure(figsize=(10, 6))

plt.barh(
top_10.index,
top_10.values,
color="steelblue",
edgecolor="black"
)

plt.title("Top 10 Products by Sales")
plt.xlabel("Total Sales")
plt.ylabel("Product Name")

plt.gca().invert_yaxis()
plt.tight_layout()
plt.show()
#step-8:Customer activity: orders each customer has made.
customer_orders = merged_data.groupby("Customer_ID")["Order_ID"].nunique().sort_values(ascending=False).head(10)

plt.figure(figsize=(9, 5))
plt.bar(customer_orders.index.astype(str), customer_orders.values,
color="purple", edgecolor="black")

plt.title("Top 10 Customers by Number of Orders")
plt.xlabel("Customer ID")
plt.ylabel("Number of Orders")
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-9:Quantity analysis:quantity varies across different products or categories.

quantity_by_category = merged_data.groupby("Category")["Quantity"].sum().sort_values(ascending=False)

plt.figure(figsize=(8, 5))
plt.bar(quantity_by_category.index, quantity_by_category.values,color="coral", edgecolor="black")

plt.title("Quantity Sold by Category")
plt.xlabel("Product Category")
plt.ylabel("Total Quantity Sold")
plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-10:Relationship between price and quantity

product_analysis = merged_data.groupby(
["Product_ID", "Product_Name"]
).agg(
Price=("Price", "first"),
Quantity=("Quantity", "sum")
).reset_index()

plt.figure(figsize=(8, 5))
plt.scatter(
product_analysis["Price"],
product_analysis["Quantity"],
color="teal",
alpha=0.7,
edgecolor="black"
)

plt.title("Product Price vs Quantity Sold")
plt.xlabel("Product Price")
plt.ylabel("Total Quantity Sold")
plt.grid(True, linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-11:Monthly sales trend: sales change month-wise.
monthly_sales = merged_data.groupby(
merged_data["Order_Date"].dt.to_period("M")
)["Total_Sales"].sum()

monthly_sales.index = monthly_sales.index.to_timestamp()

plt.figure(figsize=(10, 5))
plt.plot(
monthly_sales.index,
monthly_sales.values,
marker="o",
color="green"
)

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Total Sales")
plt.xticks(rotation=45)
plt.grid(True, linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-12:highlighting the important data: highest-selling product
product_sales = merged_data.groupby(
"Product_Name"
)["Total_Sales"].sum().sort_values(ascending=False)

top_product = product_sales.index[0]
top_value = product_sales.iloc[0]

colors = [
"red" if product == top_product else "steelblue"
for product in product_sales.index
]

plt.figure(figsize=(12, 6))
plt.bar(product_sales.index, product_sales.values,color=colors, edgecolor="black")

plt.title("Product Sales Comparison")
plt.xlabel("Product Name")
plt.ylabel("Total Sales")
plt.xticks(rotation=90)

plt.annotate(f"Highest: {top_product}",xy=(0, top_value),xytext=(10, 10),textcoords="offset points",arrowprops=dict(arrowstyle="->"))

plt.tight_layout()
plt.show()

print("Highest-selling product:", top_product)
print("Total sales:", top_value)
#step-13:Comparing categories:multiple product categories side-by-side.
category_year_sales = merged_data.pivot_table(
index="Category",
columns=merged_data["Order_Date"].dt.year,
values="Total_Sales",
aggfunc="sum",
fill_value=0
)

category_year_sales.plot(kind="bar",figsize=(10, 6),edgecolor="black")

plt.title("Category Sales Comparison by Year")
plt.xlabel("Product Category")
plt.ylabel("Total Sales")
plt.xticks(rotation=30)
plt.legend(title="Year")
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-14:Improve chart appearance:
plt.figure(figsize=(10, 5))

plt.bar(
sales_by_category.index,
sales_by_category.values,
color="steelblue",
edgecolor="black"
)

plt.title("Category-wise Sales Performance", fontsize=15)
plt.xlabel("Product Category", fontsize=12)
plt.ylabel("Total Sales", fontsize=12)

plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
#step-15:Multi-chart layout:
fig, axes = plt.subplots(2, 2, figsize=(14, 10))

# Chart 1: Monthly sales
axes[0, 0].plot( monthly_sales.index,monthly_sales.values,marker="o")
axes[0, 0].set_title("Monthly Sales")
axes[0, 0].tick_params(axis="x", rotation=45)
axes[0, 0].grid(True)

# Chart 2: Sales by category
axes[0, 1].bar(sales_by_category.index,sales_by_category.values)
axes[0, 1].set_title("Sales by Category")
axes[0, 1].tick_params(axis="x", rotation=30)

# Chart 3: Customers by city
axes[1, 0].bar(city_counts.index,city_counts.values)
axes[1, 0].set_title("Customers by City")
axes[1, 0].tick_params(axis="x", rotation=30)

# Chart 4: Top 10 products
axes[1, 1].barh(top_10.index,top_10.values)
axes[1, 1].set_title("Top 10 Products")
axes[1, 1].invert_yaxis()

plt.suptitle("Sales Analysis Dashboard", fontsize=16)
plt.tight_layout()
plt.show()
#step-16:Handle missing or irregular data:

print("Missing values in Customers:")
print(customers.isnull().sum())

print("\nMissing values in Orders:")
print(orders.isnull().sum())

print("\nMissing values in Products:")
print(products.isnull().sum())

print("\nMissing values in Combined Dataset:")
print(merged_data.isnull().sum())

print("\nDuplicate rows in Combined Dataset:")
print(merged_data.duplicated().sum())

print("\nInvalid or missing dates:")
print(merged_data["Order_Date"].isnull().sum())

print("\nInvalid quantities:")
print((merged_data["Quantity"] <= 0).sum())

print("\nUnmatched customer records:")
print(merged_data["Name"].isnull().sum())

print("\nUnmatched product records:")
print(merged_data["Product_Name"].isnull().sum())
#step-17:Save charts in different formats:

# Save category sales chart as PNG
plt.figure(figsize=(8, 5))

plt.bar(sales_by_category.index,sales_by_category.values,color="steelblue")

plt.title("Sales by Category")
plt.xlabel("Category")
plt.ylabel("Total Sales")
plt.xticks(rotation=30)
plt.tight_layout()

plt.savefig("sales_by_category.png", dpi=300)
plt.show()

# Save monthly sales chart as PDF
plt.figure(figsize=(8, 5))

plt.plot(
monthly_sales.index,
monthly_sales.values,
marker="o"
)

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Total Sales")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("monthly_sales.pdf")
plt.show()

print("Charts saved successfully.")
#step-18:Final dashboard:

fig, axes = plt.subplots(1, 3, figsize=(16, 5))

# Chart 1: Monthly sales
axes[0].plot(monthly_sales.index,monthly_sales.values,marker="o",color="green")
axes[0].set_title("Monthly Sales")
axes[0].set_xlabel("Month")
axes[0].set_ylabel("Total Sales")
axes[0].tick_params(axis="x", rotation=45)
axes[0].grid(True, alpha=0.5)

# Chart 2: Sales by category
axes[1].bar(sales_by_category.index,sales_by_category.values,color="teal")
axes[1].set_title("Sales by Category")
axes[1].set_xlabel("Category")
axes[1].set_ylabel("Total Sales")
axes[1].tick_params(axis="x", rotation=30)

# Chart 3: Top 5 products
top_5 = product_sales.head(5)

axes[2].barh(top_5.index,top_5.values,color="steelblue")
axes[2].set_title("Top 5 Products")
axes[2].set_xlabel("Total Sales")
axes[2].invert_yaxis()

fig.suptitle("Sales Analytics Dashboard", fontsize=16)
plt.tight_layout()

plt.savefig("sales_dashboard.png", dpi=300)
plt.show()
#step-19:Cluttered chart and improved chart:
# Cluttered chart
plt.figure(figsize=(12, 5))

plt.bar(product_sales.index,product_sales.values)

plt.title("All Products - Cluttered Chart")
plt.xlabel("Product Name")
plt.ylabel("Total Sales")
plt.xticks(rotation=90)
plt.show()

# Improved chart

top_10 = product_sales.head(10)

plt.figure(figsize=(10, 6))

plt.barh(top_10.index,top_10.values,color="teal",edgecolor="black")

plt.title("Top 10 Products - Improved Chart")
plt.xlabel("Total Sales")
plt.ylabel("Product Name")
plt.gca().invert_yaxis()
plt.grid(axis="x", linestyle="--", alpha=0.5)
plt.tight_layout()
plt.show()
