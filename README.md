# 🧾 PAN Number Validation Project Using SQL

## 📌 Overview
This project focuses on cleaning, validating, and categorizing Indian PAN (Permanent Account Number) data using PostgreSQL.

The goal is to ensure that each PAN number strictly follows the official format and is classified as Valid or Invalid, along with generating a summary report.

---

## 🎯 Objective
- Clean raw PAN dataset
- Validate PAN numbers based on official rules
- Categorize records into:
  - ✅ Valid PAN
  - ❌ Invalid PAN
- Generate a final summary report

---

## 📂 Dataset
- Source: Excel file (`PAN_Number_Validation_Dataset.xlsx`)
- Contains PAN numbers with possible:
  - Missing values
  - Duplicates
  - Formatting issues

---

## 🧹 Data Cleaning Steps
The following preprocessing steps were performed:

- Removed NULL / missing values
- Eliminated duplicate PAN numbers
- Trimmed leading & trailing spaces
- Converted all values to UPPERCASE

---

## ✅ PAN Validation Rules

A valid PAN must follow:

### 🔹 Format
- Exactly 10 characters
- Structure: `AAAAA1234A`

### 🔹 First 5 Characters (Alphabets)
- Must be uppercase letters
- No adjacent duplicate letters (e.g., `AABCD`)
- Cannot form sequences (e.g., `ABCDE`, `BCDEF`)

### 🔹 Next 4 Characters (Digits)
- Must be numeric
- No adjacent duplicate digits (e.g., `1123`)
- Cannot form sequences (e.g., `1234`, `2345`)

### 🔹 Last Character
- Must be an uppercase letter

### ✔ Example
```
Valid PAN: AHGVE1276F
```

---

## 🛠️ Implementation (PostgreSQL)

Key SQL concepts used:

- String functions: `SUBSTRING`, `LENGTH`, `TRIM`, `UPPER`
- Conditional logic: `CASE`
- Pattern validation
- Custom validation logic for:
  - Adjacent character checks
  - Sequence detection
- Aggregations for reporting

---

## 📊 Output

### 🔸 Categorization
- Valid PAN
- Invalid PAN

### 🔸 Summary Report Includes:
- Total records processed
- Total valid PANs
- Total invalid PANs
- Total missing PANs

---

## 📁 Project Structure
```
├── dataset/
│   └── PAN_Number_Validation_Dataset.xlsx
├── sql/
│   └── pan_validation.sql
├── README.md
```

---

## 🚀 How to Run

1. Import dataset into PostgreSQL
2. Run SQL script:
```sql
\i pan_validation.sql
```
3. View results:
- Cleaned dataset
- Validation output
- Summary report

---

## 💡 Key Learnings
- Data cleaning in SQL
- Writing validation logic using SQL
- Handling edge cases (sequences, duplicates)
- Building real-world data quality pipelines

---

## 📌 Future Improvements
- Automate validation using stored procedures
- Build API for real-time PAN validation
- Extend validation to other ID formats

---

## 👨‍💻 Author
Yasin

---

## ⭐ Support
If you found this project useful, consider giving it a ⭐ on GitHub!
