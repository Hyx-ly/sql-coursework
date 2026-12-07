USE outpatient;

-- 1. 科室 + 医生：内连接，列出每个科室的医生数
SELECT d.name AS dept, COUNT(doc.id) AS doctors
FROM department d
LEFT JOIN doctor doc ON doc.dept_id = d.id
GROUP BY d.id, d.name;

-- 2. 挂号 + 患者：列出 12 月 1 日的就诊记录
SELECT r.id, p.name, r.visit_time, r.fee
FROM registration r
JOIN patient p ON p.id = r.patient_id
WHERE DATE(r.visit_time) = '2026-12-01'
ORDER BY r.visit_time;

-- 3. 分组统计：每位医生的挂号人数与收入
SELECT doc.name, COUNT(r.id) AS visits, SUM(r.fee) AS income
FROM doctor doc
LEFT JOIN registration r ON r.doctor_id = doc.id
GROUP BY doc.id, doc.name
HAVING COUNT(r.id) > 0;

-- 4. 子查询：开过"阿莫西林"的患者
SELECT name
FROM patient
WHERE id IN (
  SELECT r.patient_id
  FROM registration r
  JOIN prescription p ON p.reg_id = r.id
  WHERE p.drug = '阿莫西林'
);

-- 5. 窗口函数：按科室给医生按挂号量排名
SELECT dept, doctor, visits,
       RANK() OVER (PARTITION BY dept ORDER BY visits DESC) AS rk
FROM (
  SELECT d.name AS dept, doc.name AS doctor, COUNT(r.id) AS visits
  FROM doctor doc
  JOIN department d ON d.id = doc.dept_id
  LEFT JOIN registration r ON r.doctor_id = doc.id
  GROUP BY d.name, doc.id, doc.name
) t;
