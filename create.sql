PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS enrollment;
DROP TABLE IF EXISTS class;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS instructor;
DROP TABLE IF EXISTS program;

CREATE TABLE student (
    studentId INTEGER PRIMARY KEY,
    studentName TEXT NOT NULL,
    studentStatus TEXT NOT NULL
);

CREATE TABLE program (
    programId INTEGER PRIMARY KEY,
    programName TEXT NOT NULL
);

CREATE TABLE instructor (
    instructorId INTEGER PRIMARY KEY,
    instructorName TEXT NOT NULL,
    instructorEmail TEXT NOT NULL
);

CREATE TABLE course (
    courseId INTEGER PRIMARY KEY,
    courseName TEXT NOT NULL,
    instructorId INTEGER NOT NULL,
    programId INTEGER NOT NULL,
    FOREIGN KEY (instructorId) REFERENCES instructor(instructorId),
    FOREIGN KEY (programId) REFERENCES program(programId)
);

CREATE TABLE class (
    classId INTEGER NOT NULL,
    courseId INTEGER NOT NULL,
    classDescription TEXT NOT NULL,
    classDate TEXT NOT NULL,
    PRIMARY KEY (classId, courseId),
    FOREIGN KEY (courseId) REFERENCES course(courseId)
);

CREATE TABLE enrollment (
    studentId INTEGER NOT NULL,
    courseId INTEGER NOT NULL,
    semester TEXT NOT NULL,
    PRIMARY KEY (studentId, courseId),
    FOREIGN KEY (studentId) REFERENCES student(studentId),
    FOREIGN KEY (courseId) REFERENCES course(courseId)
);
