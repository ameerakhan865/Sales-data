# Automated Data Cleaning Pipeline with Excel Power Query

## 📌 Project Overview
This project automates the cleaning, deduplication, and standardization of raw, messy tabular data using **Microsoft Excel Power Query (M Language)**. Instead of manually fixing formatting errors every time new data arrives, this repeatable ETL (Extract, Transform, Load) pipeline cleans the dataset in a single click.

---

## ⚠️ The Problem (Raw Data Issues)
The original raw dataset suffered from common data quality issues that prevented accurate analysis:
* **Duplicate Records & Files:** Repeated entries and overlapping source files inflating record counts and skewing totals.
* **Missing Details:** Incomplete records and null/empty values scattered across key columns.
* **Extra Whitespace:** Leading, trailing, and inconsistent blank spaces causing mismatched text values.
* **Inconsistent Date Formats:** Mixed date styles (e.g., text strings vs. standard date formats) that broke chronological sorting and filtering.

---

## 🛠️ The Solution (Power Query Transformations)
Using the Power Query Editor, I built a step-by-step transformation workflow to standardize the dataset:
1. **Removed Duplicates:** Filtered out duplicate files and redundant rows (`Table.Distinct`) to ensure every record in the final output is unique.
2. **Handled Missing Details:** Identified null and blank entries, removing unusable rows or replacing missing fields with appropriate default values.
3. **Removed Extra Blank Spaces:** Applied `Text.Trim` and `Text.Clean` transformations across text columns to eliminate hidden characters and extra spaces.
4. **Standardized Date Columns:** Parsed inconsistent date strings into a uniform `Date` data type using locale-aware formatting.
5. **Enforced Data Types:** Assigned strict data types (Text, Whole Number, Decimal, Date) to every column to prevent downstream formula errors.

---

## 📂 Repository Contents
* `query.pq` — The complete Power Query M script containing all transformation steps.
* `screenshots/` — Visual previews of the **Applied Steps** pane and the cleaned output table.

---

## 🚀 How to Use This Script
1. Open your workbook in **Microsoft Excel**.
2. Go to the **Data** tab > **Get Data** > **Launch Power Query Editor**.
3. Create a **Blank Query** (**Home** > **New Source** > **Other Sources** > **Blank Query**).
4. Click **Advanced Editor** on the **Home** tab.
5. Copy the code from `query.pq`, paste it into the editor (updating the `Source` file path to match your local dataset), and click **Done**.
6. Click **Close & Load** to output the clean table to Excel.

---

## 📸 Screenshots
*(Tip: Upload your screenshots to your GitHub repo and replace the filenames below to display them here)*

### Applied Steps Workflow
![Applied Steps](applied_steps.png)

### Cleaned Output Preview
![Cleaned Data](cleaned_output.png)
