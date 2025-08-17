CREATE TABLE coursera_enrollments (
         student_id INT, 
         student_name VARCHAR(100), 
         course_name VARCHAR(100)
     );
     CREATE TABLE udemy_enrollments (
         student_id INT, 
         student_name VARCHAR(100), 
         course_name VARCHAR(100)
     );
     INSERT INTO coursera_enrollments VALUES 
         (1, 'Amit Sharma', 'Data Science'), 
         (2, 'Neha Gupta', 'Web Development'), 
         (3, 'Rajesh Singh', 'Machine Learning');
     INSERT INTO udemy_enrollments VALUES 
         (2, 'Neha Gupta', 'Digital Marketing'), 
         (3, 'Rajesh Singh', 'Python Programming'), 
         (4, 'Ravi Jain', 'Data Analytics');


SELECT * FROM COURSERA_ENROLLMENTS
SELECT * FROM UDEMY_ENROLLMENTS

/*
List all students who have enrolled in courses from both Coursera and Udemy.
*/

SELECT C.STUDENT_NAME FROM COURSERA_ENROLLMENTS C
JOIN UDEMY_ENROLLMENTS U 
ON C.STUDENT_ID = U.STUDENT_ID
