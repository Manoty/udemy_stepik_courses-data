import pandas as pd

# Load the original CSV with a flexible encoding to avoid Unicode errors
df = pd.read_csv("seeds/udemy_courses_data.csv", encoding='latin1')

# Ensure the first column is named correctly
df.rename(columns=lambda x: x.strip(), inplace=True)

# Fix rating: replace comma with dot and convert to float
df['rating'] = df['rating'].astype(str).str.replace(',', '.').astype(float)

# Clean students column: remove non-numeric characters and convert to int
df['students'] = df['students'].astype(str).str.replace(r'[^0-9]', '', regex=True).astype(int)

# Clean price column: remove non-numeric characters and convert to float
df['price'] = df['price'].astype(str).str.replace(r'[^0-9.]', '', regex=True).astype(float)

# Save
df.to_csv("seeds/cleaned_udemy_courses_data.csv", index=False)