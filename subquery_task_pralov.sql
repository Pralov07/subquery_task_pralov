create database lms_db;
use lms_db;
 
CREATE TABLE Students (
student_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
registration_date DATE,
country VARCHAR(50)
);
 
create table instructors(
instructor_id int primary key auto_increment,	
instructor_name varchar(100),
specialization varchar(100),
joining_date date
);
 
create table courses(
course_id int primary key auto_increment,
course_name varchar(100),
category varchar(100),
course_fee decimal(10,2),
instructor_id int,
foreign key (instructor_id) references instructors(instructor_id)
);
 
create table enrollments(
enrollment_id int primary key auto_increment,
student_id int,
course_id int,
enrollment_date date,
completion_status varchar(20),
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);
 
create table assignments(
assignment_id int primary key auto_increment,
course_id int,
assignment_title varchar(100),
max_marks int,
due_date date,
foreign key (course_id) references courses(course_id)
);
 
CREATE TABLE Assignment_Submissions (
submission_id INT PRIMARY KEY,
assignment_id INT,
student_id INT,
marks_obtained INT,
submission_date DATE,
FOREIGN KEY (assignment_id)
REFERENCES Assignments(assignment_id),
FOREIGN KEY (student_id)
REFERENCES Students(student_id)
);
 
CREATE TABLE Payments (
payment_id INT PRIMARY KEY,
student_id INT,
amount_paid DECIMAL(10,2),
payment_date DATE,
payment_method VARCHAR(20),
FOREIGN KEY (student_id)
REFERENCES Students(student_id)
);
 
INSERT INTO Students VALUES
(1,'Aarav','Sharma','aarav@gmail.com','2024-01-10','Nepal'),
(2,'Priya','Joshi','priya@gmail.com','2024-01-12','India'),
(3,'Rohan','Singh','rohan@gmail.com','2024-01-15','India'),
(4,'Anisha','Shrestha','anisha@gmail.com','2024-01-18','Nepal'),
(5,'Rahul','Khanal','rahul@gmail.com','2024-01-20','Nepal'),
(6,'Sneha','Gupta','sneha@gmail.com','2024-01-22','India'),
(7,'Aman','Shah','aman@gmail.com','2024-01-25','Nepal'),
(8,'Kiran','Thapa','kiran@gmail.com','2024-01-28','Nepal'),
(9,'Sita','Rai','sita@gmail.com','2024-02-01','Nepal'),
(10,'Ram','Lama','ram@gmail.com','2024-02-03','Nepal'),
(11,'Nisha','Karki','nisha@gmail.com','2024-02-05','Nepal'),
(12,'Bikash','Adhikari','bikash@gmail.com','2024-02-08','Nepal'),
(13,'Pooja','Pandey','pooja@gmail.com','2024-02-10','India'),
(14,'Arjun','Yadav','arjun@gmail.com','2024-02-12','India'),
(15,'Riya','Sharma','riya@gmail.com','2024-02-15','India'),
(16,'Kabir','Verma','kabir@gmail.com','2024-02-17','India'),
(17,'Neha','Basnet','neha@gmail.com','2024-02-20','Nepal'),
(18,'Suman','KC','suman@gmail.com','2024-02-22','Nepal'),
(19,'Asha','Bista','asha@gmail.com','2024-02-25','Nepal'),
(20,'Dipesh','Poudel','dipesh@gmail.com','2024-02-28','Nepal');
 
INSERT INTO Instructors(instructor_name,specialization,joining_date) VALUES
('John Smith','Programming','2022-01-10'),
('Emily Davis','Data Science','2021-06-12'),
('Michael Brown','Web Development','2020-08-20'),
('Sophia Wilson','Database Systems','2021-04-15'),
('David Miller','Cyber Security','2023-02-01'),
('Olivia Taylor','AI & ML','2020-09-25'),
('James Anderson','Cloud Computing','2022-11-10'),
('Emma Thomas','Networking','2021-03-18');
 
INSERT INTO Courses(course_name,category,course_fee,instructor_id) VALUES
('Java Programming','Programming',500,1),
('Python Basics','Programming',450,1),
('Web Development','Web',600,3),
('Database Management','Database',550,4),
('Machine Learning','AI',700,6),
('Cyber Security','Security',650,5),
('Cloud Computing','Cloud',600,7),
('Networking Fundamentals','Networking',500,8),
('Data Structures','Programming',550,1),
('Data Science','Data Science',700,2),
('SQL Mastery','Database',500,4),
('Deep Learning','AI',800,6),
('Ethical Hacking','Security',750,5),
('React Development','Web',650,3),
('AWS Essentials','Cloud',700,7);
 
INSERT INTO Enrollments(student_id,course_id,enrollment_date,completion_status) VALUES
(1,1,'2024-03-01','Completed'),
(2,2,'2024-03-01','In Progress'),
(3,3,'2024-03-02','Completed'),
(4,4,'2024-03-02','In Progress'),
(5,5,'2024-03-03','Completed'),
(6,6,'2024-03-03','In Progress'),
(7,7,'2024-03-04','Completed'),
(8,8,'2024-03-04','Completed'),
(9,9,'2024-03-05','In Progress'),
(10,10,'2024-03-05','Completed'),
(11,11,'2024-03-06','Completed'),
(12,12,'2024-03-06','In Progress'),
(13,13,'2024-03-07','Completed'),
(14,14,'2024-03-07','In Progress'),
(15,15,'2024-03-08','Completed'),
(16,1,'2024-03-08','Completed'),
(17,2,'2024-03-09','In Progress'),
(18,3,'2024-03-09','Completed'),
(19,4,'2024-03-10','Completed'),
(20,5,'2024-03-10','In Progress'),
(1,6,'2024-03-11','Completed'),
(2,7,'2024-03-11','Completed'),
(3,8,'2024-03-12','Completed'),
(4,9,'2024-03-12','In Progress'),
(5,10,'2024-03-13','Completed'),
(6,11,'2024-03-13','Completed'),
(7,12,'2024-03-14','In Progress'),
(8,13,'2024-03-14','Completed'),
(9,14,'2024-03-15','Completed'),
(10,15,'2024-03-15','In Progress'),
(11,1,'2024-03-16','Completed'),
(12,2,'2024-03-16','Completed'),
(13,3,'2024-03-17','In Progress'),
(14,4,'2024-03-17','Completed'),
(15,5,'2024-03-18','Completed'),
(16,6,'2024-03-18','Completed'),
(17,7,'2024-03-19','In Progress'),
(18,8,'2024-03-19','Completed'),
(19,9,'2024-03-20','Completed'),
(20,10,'2024-03-20','Completed'),
(1,11,'2024-03-21','In Progress'),
(2,12,'2024-03-21','Completed'),
(3,13,'2024-03-22','Completed'),
(4,14,'2024-03-22','Completed'),
(5,15,'2024-03-23','In Progress'),
(6,1,'2024-03-23','Completed'),
(7,2,'2024-03-24','Completed'),
(8,3,'2024-03-24','Completed'),
(9,4,'2024-03-25','In Progress'),
(10,5,'2024-03-25','Completed');
 
INSERT INTO Assignments(course_id,assignment_title,max_marks,due_date) VALUES
(1,'Java Basics',100,'2024-04-01'),
(1,'OOP Concepts',100,'2024-04-05'),
(2,'Python Variables',100,'2024-04-06'),
(2,'Functions',100,'2024-04-08'),
(3,'HTML Project',100,'2024-04-10'),
(3,'CSS Design',100,'2024-04-12'),
(4,'SQL Queries',100,'2024-04-14'),
(4,'Normalization',100,'2024-04-16'),
(5,'Regression Model',100,'2024-04-18'),
(5,'Classification',100,'2024-04-20'),
(6,'Security Threats',100,'2024-04-22'),
(6,'Encryption',100,'2024-04-24'),
(7,'Cloud Services',100,'2024-04-26'),
(7,'Virtual Machines',100,'2024-04-28'),
(8,'OSI Model',100,'2024-04-30'),
(8,'TCP/IP',100,'2024-05-02'),
(9,'Linked List',100,'2024-05-04'),
(9,'Trees',100,'2024-05-06'),
(10,'Pandas',100,'2024-05-08'),
(10,'Visualization',100,'2024-05-10'),
(11,'Joins',100,'2024-05-12'),
(11,'Views',100,'2024-05-14'),
(12,'CNN',100,'2024-05-16'),
(12,'RNN',100,'2024-05-18'),
(13,'Penetration Testing',100,'2024-05-20'),
(13,'Vulnerabilities',100,'2024-05-22'),
(14,'React Components',100,'2024-05-24'),
(14,'Hooks',100,'2024-05-26'),
(15,'AWS EC2',100,'2024-05-28'),
(15,'AWS S3',100,'2024-05-30');
 
INSERT INTO Assignment_Submissions
(submission_id, assignment_id, student_id, marks_obtained, submission_date)
VALUES
(1,1,1,90,'2024-03-25'),
(2,1,2,85,'2024-03-25'),
(3,2,3,88,'2024-03-26'),
(4,2,4,92,'2024-03-26'),
(5,3,5,80,'2024-03-27'),
(6,3,6,95,'2024-03-27'),
(7,4,7,87,'2024-03-28'),
(8,4,8,89,'2024-03-28'),
(9,5,9,91,'2024-03-29'),
(10,5,10,84,'2024-03-29'),
(11,6,11,93,'2024-03-30'),
(12,6,12,86,'2024-03-30'),
(13,7,13,88,'2024-03-31'),
(14,7,14,90,'2024-03-31'),
(15,8,15,82,'2024-04-01'),
(16,8,16,94,'2024-04-01'),
(17,9,17,85,'2024-04-02'),
(18,9,18,89,'2024-04-02'),
(19,10,19,91,'2024-04-03'),
(20,10,20,87,'2024-04-03');
 
INSERT INTO Payments
(payment_id, student_id, amount_paid, payment_date, payment_method)
VALUES
(1,1,500.00,'2024-03-01','Card'),
(2,2,450.00,'2024-03-02','eSewa'),
(3,3,600.00,'2024-03-03','Cash'),
(4,4,550.00,'2024-03-04','Card'),
(5,5,700.00,'2024-03-05','Khalti'),
(6,6,650.00,'2024-03-06','eSewa'),
(7,7,600.00,'2024-03-07','Cash'),
(8,8,500.00,'2024-03-08','Card'),
(9,9,550.00,'2024-03-09','Khalti'),
(10,10,700.00,'2024-03-10','eSewa'),
(11,11,500.00,'2024-03-11','Card'),
(12,12,800.00,'2024-03-12','Cash'),
(13,13,750.00,'2024-03-13','Khalti'),
(14,14,650.00,'2024-03-14','Card'),
(15,15,700.00,'2024-03-15','eSewa'),
(16,16,500.00,'2024-03-16','Cash'),
(17,17,450.00,'2024-03-17','Card'),
(18,18,600.00,'2024-03-18','Khalti'),
(19,19,550.00,'2024-03-19','eSewa'),
(20,20,700.00,'2024-03-20','Cash');

select s.*, p.amount_paid  from students s join payments p on s.student_id=p.student_id
 where p.amount_paid>(select avg(amount_paid) from payments p);
 
 select * from courses where course_fee>(select avg(course_fee) from courses);
 
select i.*,c.course_fee,c.course_name from instructors i join courses c on i.instructor_id=c.instructor_id 
where c.course_fee=(select max(course_fee) from courses c);

select s.* from students s join enrollments e on s.student_id=e.student_id 
join courses c on e.course_id=c.course_id where c.course_fee=(select max(course_fee) from courses);

select * from assignments where max_marks>(select avg(max_marks) from assignments);


select student_id, first_name, last_name, email
from students
where student_id in (
    select distinct student_id 
    from assignment_submissions
);

select student_id, first_name, last_name, email
from students
where student_id not in (
    select distinct student_id 
    from assignment_submissions
);

select course_id, course_name, category
from courses
where course_id in (
    select distinct course_id 
    from enrollments
);

select course_id, course_name, category
from courses
where course_id not in (
    select distinct course_id 
    from enrollments
);

select instructor_id, instructor_name, specialization
from instructors
where instructor_id not in (
    select distinct instructor_id 
    from courses 
    where instructor_id is not null
);

select s.student_id, s.first_name, s.last_name
from students s
where (
    select sum(p.amount_paid) 
    from payments p 
    where p.student_id = s.student_id
) > (
    select avg(total_paid) 
    from (
        select sum(amount_paid) as total_paid 
        from payments 
        group by student_id
    ) as overall_averages
);
