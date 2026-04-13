# 🏥 Hospital Management System (SQL Project)

## 📌 Project Overview

This project analyzes hospital data using SQL to generate meaningful business insights.
It focuses on patient behavior, doctor performance, appointment trends, and hospital revenue.

---

## 🛠️ Tools Used

* MySQL
* SQL (Joins, Aggregations, Window Functions, CTEs)

---

## 📂 Dataset

The dataset is provided in CSV format and includes the following tables:

* Patients
* Doctors
* Appointments
* Treatments
* Billing

---

## 🔍 Key Analysis Performed

### 👥 Patient Analysis

* Total number of registered patients
* Age group segmentation (Under 18, Adults, Matured, Seniors)
* Monthly registration trends
* Location-based patient distribution
* Email domain analysis

---

### 👨‍⚕️ Doctor Analysis

* Total number of doctors
* Specialization analysis
* Experience-based ranking
* Senior vs Junior doctor segmentation
* Doctor workload analysis

---

### 📅 Appointment Analysis

* Appointment status distribution
* High-frequency status detection
* Recent appointment trends
* Daily appointment tracking
* Patient engagement risk (No-show & cancellations)

---

### 💰 Financial Analysis

* Total revenue generated
* Payment status breakdown (Paid, Pending, Failed)
* Top revenue-generating patients

---

### 🏥 Treatment Analysis

* Most common treatment types
* Cost analysis (Min, Max, Average)
* Outlier detection for high-cost treatments

---

### 🧠 Advanced Analytics

* RFM (Recency, Frequency, Monetary) segmentation
* Ranking of top doctors and patients
* Treatment frequency ranking
* End-to-end patient journey analysis

---

## 📊 Key Insights

* ❌ No new patients in last 30 days → possible marketing issue
* ⚠️ High number of failed/pending payments → revenue leakage
* 📍 Certain locations dominate patient inflow
* 📉 High cancellations indicate disengagement risk
* 👨‍⚕️ Uneven doctor workload distribution

---

## 📁 Project Structure

```
Hospital-Management-SQL-Project/
│
├── database_schema.sql
├── queries.sql
├── README.md
│
└── data/
    ├── doctors.csv
    ├── patients.csv
    ├── appointments.csv
    ├── treatments.csv
    └── billing.csv
```

---

## 🚀 How to Use

1. Create database:

```
CREATE DATABASE hospital_management;
USE hospital_management;
```

2. Run schema file:

```
database_schema.sql
```

3. Import CSV files into respective tables

4. Run:

```
queries.sql
```

---

## 🎯 Objective

To simulate a real-world hospital system and extract actionable insights using SQL.

---

## 👨‍💻 Author

**Prathamesh**
Aspiring Data Analyst

---

## ⭐ If you like this project, give it a star!
