Query 1: How many total appointments are there?

sql
SELECT COUNT(*) AS total_appointments 
FROM appointments;
Query 2: How many patients actually missed their appointment (No-Show)?

sql
SELECT no_show, COUNT(*) AS total_patients
FROM appointments
GROUP BY no_show;
Query 3: What is the average age of patients who missed vs. showed up?

sql
SELECT no_show, ROUND(AVG(age), 1) AS average_age
FROM appointments
GROUP BY no_show;
Query 4: Did SMS reminders help reduce no-shows?
SELECT "sms_received", "no_show", COUNT(*) AS total
FROM appointments
GROUP BY "sms_received", "no_show"
ORDER BY "sms_received", "no_show";