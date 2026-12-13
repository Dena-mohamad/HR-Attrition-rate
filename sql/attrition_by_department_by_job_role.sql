SELECT
    d.department,
    j.jobrole,
    COUNT(*) FILTER (WHERE f.attrition = 'Yes') AS attrition_count,
    ROUND(AVG(f.monthlyincome), 2) AS avg_monthly_income
FROM femployee f
JOIN department d 
ON f.departmentid = d.departmentid
JOIN jobrole j 
ON f.jobroleid = j.jobroleid
GROUP BY d.department, j.jobrole
ORDER BY attrition_count DESC;
