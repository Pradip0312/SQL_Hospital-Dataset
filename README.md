# SQL_Hospital-Dataset
Find Insightful Meaning Form Hospital dataset using SQL 
# Hospital Dataset — SQL Analysis and Queries

This repository includes `Hospital_Dataset.sql`, a small example dataset and a set of SQL queries that demonstrate common analyses on hospital admissions, costs, and utilization.

Use this post to understand what the SQL file contains, how to import the CSV data, and how to run the included queries.

---

## What’s included

- `Hospital_Dataset.sql` — creates the `Hospital` table and imports data from a CSV file (adjust the path for your environment). The file also contains a series of useful example queries, including totals, averages, top departments, length-of-stay calculations, and monthly reports.

Key columns:
- `Hospital_name` (varchar)
- `Location` (varchar)
- `Department` (varchar)
- `Doctors_count` (int)
- `Patients_count` (int)
- `Admission_Date` (date)
- `Discharge_Date` (date)
- `Medical_expenses` (numeric(10,2))

---

## How to import the data

The SQL file uses a `COPY` statement to load a CSV. Update the CSV path to match your environment. Example (PostgreSQL):

```sql
-- Ensure the CSV path is accessible by the database server
COPY Hospital (Hospital_name, Location, Department, Doctors_count, Patients_count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM '/absolute/path/to/Hospital_Data.csv'
DELIMITER ','
CSV HEADER;
```

If you use psql from a client and want to load from your client machine, use `\copy`:

```sh
psql -U youruser -d yourdb
\copy Hospital FROM '/local/path/Hospital_Data.csv' CSV HEADER
```

Notes:
- Adjust file path and permissions depending on whether the DB server can access the file.
- The SQL uses PostgreSQL-style date arithmetic and `DATE_TRUNC`. If you use another DB (MySQL, SQL Server), you may need to adapt date functions and `COPY` syntax.

---

## Queries included (what they do)

1. Total Number of Patients
```sql
SELECT SUM(patients_count) AS Total_Patients FROM Hospital;
```

2. Average Number of Doctors per Hospital
```sql
SELECT Hospital_name, ROUND(AVG(Doctors_count),2) AS Avg_number_of_Doctor
FROM Hospital
GROUP BY Hospital_name;
```

3. Top 3 Departments with the Highest Number of Patients
```sql
SELECT Department, Patients_count
FROM Hospital
ORDER BY Patients_count DESC
LIMIT 3;
```

4. Hospital with the Maximum Medical Expenses
```sql
SELECT Hospital_name, Medical_expenses
FROM Hospital
ORDER BY Medical_expenses DESC
LIMIT 1;
```

5. Daily Average Medical Expenses
```sql
SELECT Hospital_name, Admission_Date, ROUND(AVG(Medical_expenses),2) AS Daily_Avg_Medical_expenses
FROM Hospital
GROUP BY Hospital_name, Admission_Date
ORDER BY Admission_Date;
```

6. Longest Hospital Stay
```sql
SELECT Hospital_name, (Discharge_Date - Admission_Date) AS Hospital_stay_Time
FROM Hospital
ORDER BY Hospital_stay_Time DESC
LIMIT 1;
```

7. Total Patients Treated Per City
```sql
SELECT Location, SUM(Patients_Count) AS Total_Patients
FROM Hospital
GROUP BY Location;
```

8. Average Length of Stay Per Department
```sql
SELECT Department, ROUND(AVG(Discharge_Date - Admission_Date),2) AS Department_Avg_Stay_Length
FROM Hospital
GROUP BY Department;
```

9. Department with the Lowest Number of Patients
```sql
SELECT Department, SUM(Patients_count) AS Total_Patients
FROM Hospital
GROUP BY Department
ORDER BY Total_Patients
LIMIT 1;
```

10. Monthly Medical Expenses Report
```sql
SELECT DATE_TRUNC('month', Admission_Date) AS Month,
       SUM(Medical_expenses) AS Total_Monthly_expenses
FROM Hospital
GROUP BY DATE_TRUNC('month', Admission_Date)
ORDER BY Month;
```

---

## Suggestions & gotchas

- The existing `COPY` path in the SQL file appears to be Windows-local (e.g., `E:/Documents/...`). Replace it with the correct absolute path or use `\copy` from psql if loading from a client.
- Date arithmetic and `DATE_TRUNC` are PostgreSQL-specific. For MySQL: use `DATE_FORMAT`, `TIMESTAMPDIFF`, etc. For SQL Server: use `DATEPART` / `DATEDIFF`.
- Consider adding primary key(s) if you plan to join this table with others or enforce uniqueness.
- Validate CSV data types (dates, numeric formatting, missing values) before importing into production.

---

## Next steps / contributions

- Add a sample `Hospital_Data.csv` with anonymized demo rows so users can run the SQL out of the box.
- Add a Jupyter / SQL notebook demonstrating these queries with visualizations (bar charts for top departments, timeseries for monthly expenses).
- Create tests or constraints (e.g., non-negative counts and expenses).

---

## License & attribution

Feel free to use or adapt this file for learning and demo purposes. If you publish this publicly and want attribution, mention the original author or repository.

---

If you'd like, I can:
- create a README or DISCUSSION entry in your repository with this content,
- or open a PR with the Markdown file and the SQL file together.

Tell me the repository (owner/name) and branch and I’ll create the file for you.
```
