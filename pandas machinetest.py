import pandas as pd

df = pd.read_excel("DATASET - Pandas Machine test.xlsx")

df = df.iloc[:, 0].str.split(",", expand=True)
df.columns = ["Customer_ID", "Name", "Age", "Gender", "City",
              "Product", "Price", "Quantity", "Payment_Mode",
              "Purchase_Date"]

print(df.head())
print(df.shape)
print(df.columns)
df.info()
print(df.isnull().sum())


#____________________ Task 2: Data Cleaning ______________________

df["Age"] = pd.to_numeric(df["Age"], errors="coerce")
df["Age"] = df["Age"].fillna(df["Age"].median())

print("Duplicates before removal:", df.duplicated().sum())
df = df.drop_duplicates()

print("Duplicates after removal:", df.duplicated().sum())

df["Purchase_Date"] = pd.to_datetime(df["Purchase_Date"])

df = df.rename(columns={"Payment_Mode": "PaymentType"})

print(df.isnull().sum())
print(df.dtypes)
print(df.shape)
print(df.head())


# _______________ Task 3: Feature Engineering ________________

df["Total_Amount"] = df["Price"] * df["Quantity"]

df["Age_Group"] = pd.cut(
    df["Age"],
    bins=[0, 18, 35, 50, 100],
    labels=["Teenager", "Young Adult", "Adult", "Senior"],
    right=True
)


categorical_columns = [
    "Gender",
    "City",
    "Product",
    "PaymentType",
    "Age_Group"
]

for col in categorical_columns:
    df[col] = df[col].astype("category")

df["Customer_ID"] = pd.to_numeric(
    df["Customer_ID"], downcast="integer"
)

df["Price"] = pd.to_numeric(
    df["Price"], downcast="integer"
)

df["Quantity"] = pd.to_numeric(
    df["Quantity"], downcast="integer"
)


df["Total_Amount"] = pd.to_numeric(
    df["Total_Amount"], downcast="integer"
)

print(df.head())

print(df.dtypes)

print("Memory usage:")
print(df.memory_usage(deep=True).sum(), "bytes")



# _______________ Task 4: Data Filtering ________________________

chennai_customers = df[df["City"] == "Chennai"]
print("Customers from Chennai:")
print(chennai_customers)

older_customers = df[df["Age"] > 35]
print("Customers older than 35:")
print(older_customers)

electronics_customers = df[df["Product"] == "Electronics"]
print("Electronics purchases:")
print(electronics_customers)

high_value_transactions = df[df["Total_Amount"] > 1000]
print("High-value transactions:")
print(high_value_transactions)

chennai_query = df.query("City == 'Chennai'")
print(chennai_query)

young_customers = df.query("Age >= 18 and Age <= 35")
print(young_customers)

electronics_query = df.query("Product == 'Electronics'")
print(electronics_query)

high_value_query = df.query("Total_Amount > 1000")
print(high_value_query)

combined_filter = df[
    (df["City"] == "Chennai") & (df["Age"] > 35)
]
print(combined_filter)

combined_query = df.query(
    "Product == 'Electronics' and Total_Amount > 1000"
)
print(combined_query)

print("Chennai customers:", len(chennai_customers))
print("Older customers:", len(older_customers))
print("Electronics purchases:", len(electronics_customers))
print("High-value transactions:", len(high_value_transactions))


# ____________________ Task 5: Data Analysis ___________________

sales_by_city = df.groupby("City", observed=True)["Total_Amount"].sum()

print("Total Sales by City:")
print(sales_by_city)

average_product_price = df["Price"].mean()

print("\nAverage Product Price:")
print(average_product_price)

quantity_by_product = df.groupby("Product", observed=True)["Quantity"].sum()

print("\nTotal Quantity Sold by Product:")
print(quantity_by_product)

sales_by_product = df.groupby("Product", observed=True)["Total_Amount"].sum()

print("\nTotal Sales by Product:")
print(sales_by_product)

sales_by_gender = df.groupby("Gender", observed=True)["Total_Amount"].sum()

print("\nTotal Sales by Gender:")
print(sales_by_gender)

sales_by_payment = df.groupby("PaymentType", observed=True)["Total_Amount"].sum()

print("\nTotal Sales by Payment Type:")
print(sales_by_payment)

quantity_by_city = df.groupby("City", observed=True)["Quantity"].sum()

print("\nTotal Quantity Sold by City:")
print(quantity_by_city)

average_price_by_product = df.groupby("Product", observed=True)["Price"].mean()

print("\nAverage Price by Product:")
print(average_price_by_product)

print("\nOverall Transaction Summary:")
print(df[["Price", "Quantity", "Total_Amount"]].describe())


# _____________________ Task 6: Advanced Analysis _____________________________

df["Year"] = df["Purchase_Date"].dt.year
df["Month"] = df["Purchase_Date"].dt.month
df["Month_Name"] = df["Purchase_Date"].dt.month_name()

print("Dataset with Year and Month:")
print(df[["Purchase_Date", "Year", "Month", "Month_Name"]].head())

pivot_city_sales = pd.pivot_table(
    df,
    values="Total_Amount",
    index="City",
    aggfunc="sum",
    observed=True
)

print("\nTotal Sales by City:")
print(pivot_city_sales)

pivot_city_product = pd.pivot_table(
    df,
    values="Total_Amount",
    index="City",
    columns="Product",
    aggfunc="sum",
    fill_value=0,
    observed=True
)

print("\nSales by City and Product:")
print(pivot_city_product)

pivot_monthly_sales = pd.pivot_table(
    df,
    values="Total_Amount",
    index="Year",
    columns="Month_Name",
    aggfunc="sum",
    fill_value=0,
    observed=True
)

print("\nMonthly Sales by Year:")
print(pivot_monthly_sales)

city_payment_crosstab = pd.crosstab(
    df["City"],
    df["PaymentType"]
)

print("\nTransactions by City and Payment Type:")
print(city_payment_crosstab)

product_gender_crosstab = pd.crosstab(
    df["Product"],
    df["Gender"]
)

print("\nTransactions by Product and Gender:")
print(product_gender_crosstab)

sales_payment_crosstab = pd.crosstab(
    df["City"],
    df["PaymentType"],
    values=df["Total_Amount"],
    aggfunc="sum"
).fillna(0)

print("\nTotal Sales by City and Payment Type:")
print(sales_payment_crosstab)

monthly_sales = df.groupby(
    ["Year", "Month"], observed=True
)["Total_Amount"].sum().sort_index()

print("\nMonthly Sales Trend:")
print(monthly_sales)


# _______________________ Task 7: Data Integration _________________________

import pandas as pd

city_region = {
    "City": [
        "Chennai",
        "Mumbai",
        "Delhi",
        "Bangalore",
        "Hyderabad",
        "Kolkata",
        "Pune",
        "Kochi"
    ],
    "Region": [
        "South",
        "West",
        "North",
        "South",
        "South",
        "East",
        "West",
        "South"
    ]
}

region_df = pd.DataFrame(city_region)

print("City-Region Dataset:")
print(region_df)

df = pd.merge(
    df,
    region_df,
    on="City",
    how="left"
)

print("\nMerged Dataset:")
print(df.head())

print("\nDataset Shape:")
print(df.shape)

print("\nRegion-wise Missing Values:")
print(df["Region"].isnull().sum())

print("\nSales by Region:")
print(df.groupby("Region", observed=True)["Total_Amount"].sum())


# ________________ Task 8: Data Export ___________________________

df.to_csv("final_dataset.csv", index=False)

df.to_excel("final_dataset.xlsx", index=False)

df.to_json("final_dataset.json", orient="records", indent=4)


#____________________ Task 9 — Aggregation and Transformation ______________


summary = df.groupby("City", observed=True).agg(
    Total_Sales=("Total_Amount", "sum"),
    Average_Sales=("Total_Amount", "mean"),
    Average_Price=("Price", "mean"),
    Total_Quantity=("Quantity", "sum"),
    Transaction_Count=("Customer_ID", "count")
)
print(summary)

df["Sales_Category"] = df["Total_Amount"].apply(
    lambda amount: "High" if amount >= 1000 else "Low"
)

print(df[["Total_Amount", "Sales_Category"]].head())

#______  checking unique id ___
print("All IDs unique:", df["Customer_ID"].is_unique)

print("Unique customers:", df["Customer_ID"].nunique())

repeated_ids = df.loc[
    df["Customer_ID"].duplicated(keep=False),
    "Customer_ID"
].drop_duplicates()

print("Repeated Customer_ID values:")
print(repeated_ids)

