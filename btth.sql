CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);



-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');



INSERT INTO Course VALUES
	('C00001', 'Database Systems', 7),
    ('C00002', 'Database Systems 2', 3),
    ('C00003', 'Database Systems 3', 5);

INSERT INTO Enrollment VALUES
	('S00001', 'C00001', 7),
    ('S00008', 'C00001', 10),
    ('S00003', 'C00001', 7.5),
    ('S00006', 'C00002', 9),
    ('S00005', 'C00003', 7);


CREATE OR REPLACE VIEW ViewStudentBasic AS
SELECT s.StudentID, s.FullName, d.DeptName
FROM Student s
JOIN Department d ON s.DeptID = d.DeptID;
SELECT * FROM ViewStudentBasic;



CREATE INDEX idxFullName ON Student(FullName);


DELIMITER //
CREATE PROCEDURE GetStudentsIT()
	BEGIN
		SELECT s.StudentID, s.FullName, d.DeptName
        FROM Student s
        JOIN Department d ON s.DeptID = d.DeptID
        WHERE DeptName = 'Information Technology';
        END //
DELIMITER ;

CALL GetStudentsIT();



CREATE OR REPLACE VIEW ViewStudentCountByDept AS
SELECT d.DeptName, COUNT(s.StudentID) AS TotalStudents
FROM Department d
JOIN Student s ON s.DeptID = d.DeptID
GROUP BY d.DeptName;
SELECT * FROM ViewStudentCountByDept;

SELECT * FROM ViewStudentCountByDept
ORDER BY TotalStudents DESC
LIMIT 1;

DROP PROCEDURE GetTopScoreStudent;
DELIMITER //
CREATE PROCEDURE GetTopScoreStudent(IN varCourseID VARCHAR(6))
	BEGIN
		SELECT s.FullName, c.CourseName, e.Score
        FROM Enrollment e
        JOIN Student s ON e.StudentID = s.StudentID
        JOIN Course c ON e.CourseID = c.CourseID
        WHERE CourseID = varCourseID AND Score =(
        SELECT MAX(Score)
        FROM Enrollment
        WHERE CourseID = varCourseID);
	END //
DELIMITER ;

CALL GetTopScoreStudent('C00001');


