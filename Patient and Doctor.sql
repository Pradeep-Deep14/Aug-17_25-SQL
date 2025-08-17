CREATE TABLE patients (
         patient_id INT, 
         patient_name VARCHAR(100), 
         doctor_id INT
     );
     CREATE TABLE doctors (
         doctor_id INT, 
         doctor_name VARCHAR(100)
     );
     INSERT INTO patients VALUES 
         (1, 'Rajesh Patel', 1), 
         (2, 'Sita Verma', 2), 
         (3, 'Anil Sharma', 1), 
         (4, 'Kiran Rao', 3), 
         (5, 'Pooja Joshi', 2);
     INSERT INTO doctors VALUES 
         (1, 'Dr. A. Kumar'), 
         (2, 'Dr. B. Singh'), 
         (3, 'Dr. C. Shah');

SELECT * FROM PATIENTS

SELECT * FROM DOCTORS

/*
List all patients with their doctor names.
*/

SELECT P.PATIENT_NAME,
	   D.DOCTOR_NAME
FROM PATIENTS P
JOIN DOCTORS D
ON P.DOCTOR_ID = D.DOCTOR_ID

