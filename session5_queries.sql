USE DANPSS;

SELECT COUNT(*) AS total_alumni FROM alumni;

SELECT COUNT(*) AS total_students FROM student;

SELECT COUNT(*) AS total_jobs FROM job;

SELECT company, COUNT(*) AS total_jobs
FROM job
GROUP BY company;

SELECT company, COUNT(*) AS total_alumni
FROM alumni
GROUP BY company;

SELECT department, COUNT(*) AS total_students
FROM student
GROUP BY department;

SELECT * FROM job
WHERE company LIKE '%TCS%';

SELECT * FROM job
WHERE location = 'Hyderabad';