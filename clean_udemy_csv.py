import pandas as pd

# Load CSV with a flexible encoding to avoid Unicode errors
df = pd.read_csv("seeds/udemy_courses_data.csv", encoding='latin1')

# Ensure columns are strings for cleaning
df['rating'] = df['rating'].astype(str).str.replace(',', '.')
df['students'] = df['students'].astype(str).str.replace(r'[^0-9]', '', regex=True)
df['price'] = df['price'].astype(str).str.replace(r'[^0-9.]', '', regex=True)

# Convert cleaned columns to correct types
df['rating'] = df['rating'].astype(float)
df['students'] = df['students'].astype(int)
df['price'] = df['price'].astype(float)

# Save cleaned CSV as UTF-8
df.to_csv("seeds/udemy_courses_data_clean.csv", index=False, encoding='utf-8')
