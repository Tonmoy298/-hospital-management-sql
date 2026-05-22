USE `hospital_db`;

INSERT INTO `departments` (`dept_name`, `location`, `phone`) VALUES
('Cardiology', 'Block A', '01711000001'),
('Neurology', 'Block B', '01711000002'),
('Orthopedics', 'Block C', '01711000003'),
('Pediatrics', 'Block D', '01711000004'),
('Emergency', 'Ground Floor', '01711000005');

INSERT INTO `doctors` (`first_name`, `last_name`, `specialization`, `dept_id`, `phone`, `email`, `salary`, `joining_date`) VALUES
('Rahim', 'Uddin', 'Cardiologist', 1, '01722034001', 'rahim@hospital.com', 80000.00, '2020-01-15'),
('Fatema', 'Begum', 'Neurologist', 2, '01722000702', 'fatema@hospital.com', 85000.00, '2019-03-20'),
('Karim', 'Hossain', 'Orthopedic Surgeon', 3, '01722100003', 'karim@hospital.com', 90000.00, '2018-07-10'),
('Nadia', 'Islam', 'Pediatrician', 4, '01722000114', 'nadia@hospital.com', 75000.00, '2021-05-01'),
('Arif', 'Chowdhury', 'Emergency Specialist', 5, '01722092005', 'arif@hospital.com', 70000.00, '2022-02-14');

INSERT INTO `patients` (`first_name`, `last_name`, `date_of_birth`, `gender`, `blood_group`, `phone`, `email`, `address`, `emergency_contact`) VALUES
('Sazid', 'Khan', '1995-04-10', 'Male', 'A+', '01733000001', 'sazid@email.com', 'Dhaka', '01799000001'),
('Ayesha', 'Rahman', '1988-08-22', 'Female', 'B+', '01733000002', 'ayesha@email.com', 'Chittagong', '01799000002'),
('Tanvir', 'Alam', '2000-12-05', 'Male', 'O+', '01733000003', 'tanvir@email.com', 'Sylhet', '01799000003'),
('Nusrat', 'Jahan', '1992-06-18', 'Female', 'AB+', '01733000004', 'nusrat@email.com', 'Rajshahi', '01799000004'),
('Rafiq', 'Hossain', '1975-01-30', 'Male', 'O-', '01733000005', 'rafiq@email.com', 'Khulna', '01799000005');

INSERT INTO `appointments` (`patient_id`, `doctor_id`, `appt_date`, `appt_time`, `status`, `reason`) VALUES
(1, 1, '2025-05-01', '10:00:00', 'Completed', 'Chest pain'),
(2, 2, '2025-05-05', '11:30:00', 'Completed', 'Headache'),
(3, 3, '2025-05-10', '09:00:00', 'Scheduled', 'Knee pain'),
(4, 4, '2025-05-12', '14:00:00', 'Cancelled', 'Fever'),
(5, 1, '2025-05-15', '16:00:00', 'No-Show', 'Breathing issue');

INSERT INTO `medical_records` (`patient_id`, `doctor_id`, `appt_id`, `diagnosis`, `prescription`, `treatment`, `visit_date`, `follow_up_date`) VALUES
(1, 1, 1, 'Mild angina', 'Aspirin 75mg', 'Rest and medication', '2025-05-01', '2025-06-01'),
(2, 2, 2, 'Migraine', 'Sumatriptan 50mg', 'Avoid stress', '2025-05-05', '2025-05-20');

INSERT INTO `rooms` (`room_number`, `room_type`, `dept_id`, `capacity`, `is_occupied`, `daily_charge`) VALUES
('R101', 'General', 1, 4, 0, 500.00),
('R201', 'ICU', 2, 1, 1, 3000.00),
('R301', 'Private', 3, 1, 0, 2000.00),
('R401', 'Semi-Private', 4, 2, 1, 1000.00),
('E001', 'Emergency', 5, 6, 1, 1500.00);