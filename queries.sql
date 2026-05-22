USE `hospital_db`;

-- 1. All doctors with their specialization and department
SELECT d.first_name, d.last_name, d.specialization, dept.dept_name
FROM doctors d
JOIN departments dept ON d.dept_id = dept.dept_id;

-- 2. Total appointments per doctor
SELECT d.first_name, d.last_name, COUNT(a.appt_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY total_appointments DESC;

-- 3. List of completed appointments
SELECT p.first_name AS patient, d.first_name AS doctor,
       a.appt_date, a.appt_time, a.reason
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Completed';

-- 4. Currently occupied rooms
SELECT room_number, room_type, daily_charge, dept_name
FROM rooms r
JOIN departments d ON r.dept_id = d.dept_id
WHERE r.is_occupied = 1;

-- 5. Total doctors per department
SELECT dept.dept_name, COUNT(d.doctor_id) AS total_doctors
FROM departments dept
LEFT JOIN doctors d ON dept.dept_id = d.dept_id
GROUP BY dept.dept_id, dept.dept_name;

-- 6. Doctor with the highest salary
SELECT first_name, last_name, specialization, salary
FROM doctors
ORDER BY salary DESC
LIMIT 1;

-- 7. Patients with medical records
SELECT p.first_name, p.last_name, m.diagnosis,
       m.prescription, m.visit_date, m.follow_up_date
FROM medical_records m
JOIN patients p ON m.patient_id = p.patient_id;

-- 8. Patient count by blood group
SELECT blood_group, COUNT(*) AS total_patients
FROM patients
GROUP BY blood_group
ORDER BY total_patients DESC;

-- 9. Patients who never made an appointment
SELECT p.first_name, p.last_name, p.phone
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.appt_id IS NULL;

-- 10. Total salary cost per department
SELECT dept.dept_name, SUM(d.salary) AS total_salary_cost
FROM doctors d
JOIN departments dept ON d.dept_id = dept.dept_id
GROUP BY dept.dept_id, dept.dept_name
ORDER BY total_salary_cost DESC;