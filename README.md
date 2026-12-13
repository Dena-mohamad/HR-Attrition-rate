# HR Attrition Analysis

End-to-end analysis of employee attrition for a 1,470-employee dataset: a Power BI star-schema model and dashboard, a SQL query, a Python experience-level classification, and a stakeholder presentation with recommendations.

**Headline:** 237 of 1,470 employees left (**16.1% attrition**). Attrition is concentrated in specific groups rather than spread evenly.

## Key findings

| Finding | Number |
|---|---|
| Overtime workers leave vs. non-overtime | 30.5% vs. 10.4% |
| Sales Representatives attrition (33 of 83) | 39.8% |
| Ages 18-30 / single employees | 25.9% / 25.5% |
| Avg. monthly income, leavers vs. stayers | 4,787 vs. 6,833 |

Findings are associations from a single snapshot, not proven causes. Some segments are small (about 80 people), so those rates are indicative. See the presentation for the full story and recommendations.

## Dashboard preview

**HR Overview**

![HR Overview](images/01_hr_overview.png)

**Attrition Analysis**

![Attrition Analysis](images/02_attrition_analysis.png)

**Key findings and recommendations**

![Business Insights](images/03_business_insights.png)

## Repository contents

| Folder | File | What it is |
|---|---|---|
| `powerbi/` | `HR_Case_Study.pbix` | Star-schema model (`fEmployee`, `dDepartment`, `dJobRole`, plus a `Key Measures` table) and a 3-page dashboard: **HR Overview**, **Attrition Analysis**, **Attrition Drivers & Business Insights** |
| `sql/` | `attrition_by_department_by_job_role.sql` | Joins the employee fact table to the Department and Job Role dimensions; returns attrition count and average monthly income per department and role, sorted by attrition count |
| `python/` | `Employees_Experience_Levels.ipynb` | Classifies employees by total working years (Junior < 5, Mid 5-9, Senior 10+) and summarises headcount per level |
| `presentation/` | `HR_Attrition_Insights.pptx` | 9-slide stakeholder briefing: who is leaving, why, four recommended actions, and decisions needed |
| `images/` | `*.png` | Screenshots of the three dashboard pages |
| `data/` | `HR_Employee_Attrition.csv` | Source dataset (1,470 rows, 35 columns) |

## SQL

The query is written for PostgreSQL (`COUNT(*) FILTER (WHERE ...)`) and assumes the Power BI tables are loaded as `femployee`, `department` and `jobrole`.

```sql
SELECT
    d.department,
    j.jobrole,
    COUNT(*) FILTER (WHERE f.attrition = 'Yes') AS attrition_count,
    ROUND(AVG(f.monthlyincome), 2) AS avg_monthly_income
FROM femployee f
JOIN department d ON f.departmentid = d.departmentid
JOIN jobrole j ON f.jobroleid = j.jobroleid
GROUP BY d.department, j.jobrole
ORDER BY attrition_count DESC;
```

Top of the result:

| Department | Job role | Attrition count | Avg. monthly income |
|---|---|---|---|
| Research & Development | Laboratory Technician | 62 | 3,237.17 |
| Sales | Sales Executive | 57 | 6,924.28 |
| Research & Development | Research Scientist | 47 | 3,239.97 |
| Sales | Sales Representative | 33 | 2,626.00 |
| Human Resources | Human Resources | 12 | 4,235.75 |

## Python: experience levels

| ExperienceLevel | EmployeeCount |
|---|---|
| Junior | 228 |
| Mid | 493 |
| Senior | 749 |

## Recommendations (from the presentation)

1. **Cap overtime**: review workload and travel, starting with single and under-30 staff.
2. **Fix the Sales Representative role**: review pay, targets and career path (Lab Technicians too).
3. **Strengthen the first year**: onboarding, mentoring, a clear promotion path; test stock options.
4. **Act on survey signals**: flag low job involvement, work-life balance and satisfaction scores.

## Tools

Power BI (data modelling, DAX, visuals) · SQL (PostgreSQL) · Python (pandas) · PowerPoint

## Data source

The data is the public IBM HR Analytics Employee Attrition & Performance sample dataset (fictional data created by IBM data scientists).

## Author

Dena Mohamad · [LinkedIn](https://www.linkedin.com/in/dena-mohamad)
