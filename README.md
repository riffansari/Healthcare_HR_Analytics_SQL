# HR Analytics: Workforce Risk & Wellbeing - SQL + Power BI

An end-to-end HR analytics project: SQL explores and analyses employee wellbeing data, and a Power BI dashboard turns the results into a clear view of stress, burnout, job satisfaction and turnover risk across a healthcare workforce.

> **Dataset:** HR wellbeing data for **5,000 healthcare employees** across **10 departments**, with 10 columns: employee ID, employee type, department, main workplace factor, stress level, burnout frequency, job satisfaction, access to Employee Assistance Programs (EAPs), mental health absences and turnover intention. The data is complete, with no missing values and no duplicate employees.

---

## 📊 Dashboard Preview

![HR Analytics Dashboard](images/dashboard-preview.png)

The dashboard is a single page, **HR Analytics: Workforce Risk & Wellbeing**. Three slicers let HR teams explore the data without touching the underlying tables.

| Component | Type | What it shows |
|---|---|---|
| **KPI cards** | Cards | Employees, average stress level, turnover intention %, average job satisfaction and EAP access % |
| **Avg. Stress by Department** | Clustered bar chart | Average stress level for each of the 10 departments |
| **Stress & Absences by Workplace Factor** | Line and column chart | Average stress level and average mental health absences for each workplace factor |
| **Turnover Intention by Department** | 100% stacked bar chart | Share of employees who intend to leave or stay, by department |
| **Stress vs Job Satisfaction** | Scatter plot | Average job satisfaction at each stress level |
| **Burnout Frequency** | Donut chart | Share of employees who burn out often, occasionally or never |
| **Risk Level** | Donut chart | Employees split into High, Medium and Low risk (from SQL) |
| **High-Risk Employees by Department** | Bar chart | Number of High Risk employees in each department (from SQL) |
| **EAP Access / Department / Workplace Factor** | Slicers | Filter the workforce charts |

---

## 💼 Business Value

Most organisations collect employee wellbeing data but struggle to act on it. Which departments are under the most strain? What is driving burnout? Who is likely to leave, and are support programmes reaching the right people? This project answers those questions with documented SQL and a dashboard that flags the employees most at risk.

**What the project delivers**

- **An early warning on retention.** A clear High Risk definition (high stress, frequent burnout, low job satisfaction and intention to leave) shows how many employees need attention and where they work.
- **Causes, not just symptoms.** Stress, burnout, absences and turnover intention are linked back to the workplace factor employees report.
- **Department-level focus.** Departments can be compared on stress, turnover intention and risk, so support goes where it is needed most.
- **A check on support programmes.** EAP access sits next to stress and absence figures, so the programme's reach and effect can be questioned.
- **Traceable numbers.** Every figure comes from commented SQL, so the analysis can be reviewed and repeated.

**Decisions it can support**

| Business question | Dashboard view | Example decision |
|---|---|---|
| Which departments are under the most strain? | Avg. Stress by Department | Prioritise workload reviews and extra support |
| What is driving stress and absences? | Stress & Absences by Workplace Factor | Tackle the biggest drivers first, such as workload |
| Who is likely to leave? | Turnover Intention + Risk Level | Run retention conversations and stay interviews |
| Where are the High Risk employees? | High-Risk Employees by Department | Target wellbeing resources and manager check-ins |
| Does low satisfaction go with higher stress? | Stress vs Job Satisfaction | Treat stress and engagement as linked problems |
| Do employees with EAP access fare better? | EAP slicer + Stress & Absences chart | Review how well the EAP is promoted and used |

### Sample insights from the data

These figures come from the SQL scripts and the dashboard in this repository. Rows marked † were calculated from the underlying data and are not in the current scripts or dashboard.

| Area | Finding |
|---|---|
| **Overall** | **5,000** employees. Average stress is **7.33** and average job satisfaction **2.20**. **44.4%** burn out often, **66.7%** say they intend to leave, and **71.9%** have EAP access |
| **Department stress** | **ICU** has the highest average stress (**8.01**), then General Practice (7.82). **Administration** is lowest at 5.52 |
| **Turnover intention** | Highest in **General Practice (74.7%)** and lowest in **Administration (54.6%)** |
| **Workplace factors** | **Heavy Workload** is the most reported factor (**42.8%** of employees) and has the highest average stress (**8.20**), ahead of Work-Life Imbalance (8.02) and Safety Concerns (8.01) |
| **Burnout and stress** | Employees who burn out often average a stress level of **7.86**, against 6.63 for those who never do |
| **Employees planning to leave** | They report higher stress (7.59 vs 6.81), lower job satisfaction (1.93 vs 2.74) and more mental health absences (7.62 vs 6.95) than those planning to stay |
| **Risk levels** | **1,170 employees (23.4%) are High Risk**, 3,216 (64.3%) Medium and 614 (12.3%) Low |
| **High Risk by department** | **General Medicine** has the most High Risk employees (**350**), then ICU (149) and Outpatient Services (130). Relative to size, **ICU and General Practice are about 30% High Risk** †, while Administration has only 17 High Risk employees |
| **Job satisfaction †** | About **81% and 80%** of employees with job satisfaction of 1 or 2 intend to leave, against 42% or less at levels 3 to 5 |
| **EAP access †** | Average stress is almost identical with and without EAP access (7.32 vs 7.35), but employees with access average **6.81** mental health absences against **8.89** without. This is an association, not proof that the programme caused the difference |

> **Risk definitions (as implemented in the SQL):** **High Risk** = stress level 8 or above, burnout "Often", job satisfaction 2 or below and intends to leave. **Medium Risk** = any other employee with stress level 5 to 7, burnout "Occasionally" or job satisfaction of 3. **Low Risk** = everyone else.

### Beyond Healthcare

The analysis is not specific to healthcare. Any organisation with an HR function that collects similar employee survey data (banking, retail, hospitality, technology, manufacturing, education or logistics, for example) can reuse the SQL scripts and the dashboard by swapping in its own dataset.

| In this project | Could become |
|---|---|
| Healthcare departments | Teams, branches, stores or sites |
| Employee type | Job role or grade |
| Workplace factor | Any engagement or morale driver |
| EAP access | Any wellbeing or support benefit |
| High Risk rule (stress, burnout, satisfaction, turnover intention) | Thresholds each organisation sets for its own scales |

--- 

## 🧮 SQL Highlights

**Duplicate check**: numbers each row per employee, so any `row_num` above 1 is a repeated employee.

```sql
WITH DuplicateCTE AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Employee_ID ORDER BY Employee_Type) AS row_num
    FROM healthcare_dataset
)
SELECT * FROM DuplicateCTE WHERE row_num > 1;
```

**Turnover rate by department**: conditional counting turns a Yes/No column into a percentage.

```sql
SELECT Department,
       COUNT(CASE WHEN Turnover_Intention = 'Yes' THEN 1 END) AS Employees_Leaving,
       COUNT(*) AS Total_Employees,
       ROUND(COUNT(CASE WHEN Turnover_Intention = 'Yes' THEN 1 END) * 100.0 / COUNT(*), 2) AS Turnover_Percentage
FROM healthcare_dataset
GROUP BY Department
ORDER BY Turnover_Percentage DESC;
```

**Risk classification**: a CTE labels every employee, and the same logic feeds both the Risk Level and High-Risk by Department visuals.

```sql
WITH EmployeeRisk AS (
    SELECT Employee_ID, Department,
        CASE
            WHEN Stress_Level >= 8
             AND Burnout_Frequency = 'Often'
             AND Job_Satisfaction <= 2
             AND Turnover_Intention = 'Yes' THEN 'High Risk'
            WHEN Stress_Level BETWEEN 5 AND 7
              OR Burnout_Frequency = 'Occasionally'
              OR Job_Satisfaction = 3 THEN 'Medium Risk'
            ELSE 'Low Risk'
        END AS HR_Risk_Level
    FROM healthcare_dataset
)
SELECT HR_Risk_Level, COUNT(*) AS Employee_Count
FROM EmployeeRisk
GROUP BY HR_Risk_Level;
```
---

## 🛠️ Skills Demonstrated

| Category | Skills |
|---|---|
| **SQL** | CTEs, window functions (`ROW_NUMBER`, `RANK`), conditional aggregation, `CASE`, `GROUP BY` and `HAVING`, subqueries, `ROUND` |
| **Data quality** | Structure checks, category review, min/max/average profiling, duplicate and missing-value checks |
| **Power BI** | CSV and MySQL data sources, SQL query results as tables, relationships, DAX measures, charts, slicers |
| **HR analytics** | Stress, burnout, job satisfaction, absence and turnover analysis, employee risk scoring |
| **Business communication** | Turning wellbeing data into risk levels and decision-ready views |

---

## 🚀 Getting Started

**Requirements:** MySQL 8.0 or later (the scripts use CTEs and window functions) and [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free, Windows).

1. Create a database named `healthcare_employees` and import `Healthcare_ Dataset.csv` into a table named `healthcare_dataset` (for example with the MySQL Workbench Table Data Import Wizard).
2. Run `Data Exploration.sql`, then `Exploratory Data Analysis.sql`, section by section.
3. Open `Healthcare Dashboard.pbix` in Power BI Desktop. It opens with its data already loaded. To refresh it, use **Home → Transform data → Data source settings** to point the CSV source at the file in this folder and the MySQL source at your server (the saved settings use `localhost` and the `healthcare_employees` database).

> **Tip:** The three slicers filter the workforce charts. The Risk Level donut and the High-Risk Employees chart come from SQL results, so the slicers do not filter them. Clicking a department in the High-Risk Employees chart filters the workforce charts to that department. The KPI cards show full-workforce values.

---

## 📁 Repository Structure

```text
hr-analytics-sql-powerbi/
├── raw-data.csv                       # Raw employee wellbeing data
├── sql/
   └── data-exploration.sql             # Structure, profiling, duplicate and missing-value checks
   └── exploratory-analysis.sql         # Workforce, stress, burnout, turnover and risk analysis
├── hr-analytics.pbix                   # Power BI report
├── images/
    └── dashboard-preview.png           # Dashboard screenshot used in this README
└── README.md
```


## 🔭 Potential Enhancements

- **Refine the Medium and Low risk rules.** Employees with high stress or frequent burnout can currently fall into Low Risk, so adding those conditions would make the lower tiers more meaningful.
- **Replace the typed KPI cards with measures** so they respond to slicers. The model already contains `Stress %` and `Satisfaction %` measures that the report does not yet use.
- **Add an EAP view of mental health absences** and a **job satisfaction vs turnover view**, since both show clear differences in the data.
- **Track change over time** by adding survey dates, so improvements and new hotspots can be measured.
- **Protect employee-level data.** Anonymise or restrict the Employee_ID list when the report is shared.

---

## 👤 Author

**Riffansari** · [GitHub](https://github.com/riffansari)

<!-- Add your LinkedIn or email here -->

*This project uses sample data for portfolio and learning purposes.*
