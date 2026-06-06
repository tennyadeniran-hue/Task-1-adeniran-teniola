import pandas as pd

print("===== PROJECT 1: DATA CLEANING =====")

# Load dataset
df = pd.read_excel("Dataset for Data Analytics (1).xlsx")

print("\n===== INITIAL DATA OVERVIEW =====")
print("Shape:", df.shape)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicates:", df.duplicated().sum())

print("\n===== DATA CLEANING PROCESS =====")

# Remove duplicates
df = df.drop_duplicates()
print("Duplicates removed. New shape:", df.shape)

# Fill missing values
df["CouponCode"] = df["CouponCode"].fillna("No Coupon")

# Convert Date column
df["Date"] = pd.to_datetime(df["Date"], errors="coerce")

# Drop invalid dates
df = df.dropna(subset=["Date"])

# Clean text columns
for col in ["Product", "CouponCode", "PaymentMethod"]:
        df[col] = df[col].str.strip()

# Save cleaned dataset
df.to_excel("Cleaned_Dataset.xlsx", index=False)

print("\n===== CLEANING COMPLETE =====")
print("Cleaned dataset saved as 'Cleaned_Dataset.xlsx'")
print("Final Shape:", df.shape)