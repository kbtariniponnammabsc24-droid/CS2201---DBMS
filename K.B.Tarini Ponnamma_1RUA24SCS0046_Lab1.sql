create database universitydb;
use universitydb;
create table Departments (
    DepartmentID int primary key,
    DepartmentName varchar(100)
);
create table Students (
    StudentID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(100),
    DOB date,
    DepartmentID int,
    foreign key (DepartmentID) references Departments(DepartmentID)
);
create table Professors (
    ProfessorID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(100),
    Salary decimal(10,2),
    DepartmentID int,
    foreign key (DepartmentID) references Departments(DepartmentID)
);
create table Courses (
    CourseID int primary key,
    CourseName varchar(100),
    Credits int,
    DepartmentID int,
    ProfessorID int,
    foreign key (DepartmentID) references Departments(DepartmentID),
    foreign key (ProfessorID) references Professors(ProfessorID)
);
create table Enrollments (
    EnrollmentID int primary key,
    StudentID int,
    CourseID int,
    EnrollmentDate date,
    foreign key (StudentID) references Students(StudentID),
    foreign key (CourseID) references Courses(CourseID)
);


