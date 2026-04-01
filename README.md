# goit-rdb-fp

# 📊 Final Project — Relational Databases (SQL)

## 📌 Project Description

This project focuses on working with a relational database and includes:

* data import and exploration
* normalization to the Third Normal Form (3NF)
* analytical SQL queries
* working with dates
* creating a custom SQL function

The dataset contains information about infectious diseases across different countries and years.

---

## 🗂 Database Structure

### Original Table:

* `infectious_cases`

Contains:

* country (`Entity`)
* country code (`Code`)
* year (`Year`)
* number of disease cases (including `Number_rabies`)

---

## 🔧 Normalization (3NF)

The table was normalized into two separate tables:

### 1. `locations`

Stores unique countries:

* `id`
* `entity`
* `code`

### 2. `cases`

Stores:

* `location_id` (foreign key to locations)
* `year`
* `number_rabies`

This eliminates data duplication and improves database structure.

---

## 📈 Data Analysis

For each country, the following metrics were calculated:

* average value (AVG)
* minimum value (MIN)
* maximum value (MAX)
* total sum (SUM)

⚠️ Empty values were filtered out before calculations.

Results are:

* sorted by average value (descending)
* limited to top 10 records

---

## 📅 Working with Dates

The following attributes were created:

* first day of the year (`MAKEDATE`)
* current date (`CURDATE`)
* difference in years (`TIMESTAMPDIFF`)

---

## ⚙️ Custom Function

A custom function was created:

```
year_difference(input_year INT)
```

The function:

* takes a year as input
* returns the difference in years between that year and the current date

---

## 📸 Results

The project includes screenshots of:

* data import
* table structure
* analytical queries
* date calculations
* function execution

---

## 🚀 Technologies Used

* SQL (MySQL)
* MySQL Workbench

---

## 📎 Conclusion

In this project:

* database normalization was implemented
* analytical queries were performed
* built-in SQL functions were used
* a custom function was created

---

## 👤 Author

Yuliya Kostenko

