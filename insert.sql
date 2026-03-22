INSERT INTO student (studentId, studentName, studentStatus) VALUES
(1, 'Alice Zhang', 'Enrolled'),
(2, 'Brian McCarthy', 'Enrolled'),
(3, 'Carmen Lopez', 'Pending'),
(4, 'David Kim', 'Graduated');

INSERT INTO program (programId, programName) VALUES
(1, 'Computer Science'),
(2, 'Web Minor'),
(3, 'Data Science Minor');

INSERT INTO instructor (instructorId, instructorName, instructorEmail) VALUES
(1, 'Dr. Karlstein', 'karlstein@nyu.edu'),
(2, 'Prof. Wong', 'wong@nyu.edu'),
(3, 'Dr.Cordoza', 'chen@nyu.edu');

INSERT INTO course (courseId, courseName, instructorId, programId) VALUES
(1, 'Intro to Databases', 1, 1),
(2, 'Web Development', 2, 1),
(3, 'Python', 3, 2);

INSERT INTO class (classId, courseId, classDescription, classDate) VALUES
(1, 1, 'Week 1: SQL Basics', '2025-09-01'),
(2, 1, 'Week 2: Joins', '2025-09-08'),
(1, 2, 'Week 1: HTML', '2025-09-01');

INSERT INTO enrollment (studentId, courseId, semester) VALUES
(1, 1, 'Fall 2025'),
(1, 2, 'Fall 2025'),
(2, 1, 'Fall 2025'),
(3, 3, 'Spring 2026'),
(4, 1, 'Spring 2025');



