DROP DATABASE IF EXISTS azure_company;
CREATE DATABASE azure_company CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE azure_company;

CREATE TABLE employee (
    Fname VARCHAR(20) NOT NULL,
    Minit CHAR(1),
    Lname VARCHAR(20) NOT NULL,
    Ssn CHAR(9) NOT NULL,
    Bdate DATE,
    Address VARCHAR(80),
    Sex CHAR(1),
    Salary DECIMAL(10,2),
    Super_ssn CHAR(9),
    Dno INT,
    CONSTRAINT pk_employee PRIMARY KEY (Ssn),
    CONSTRAINT fk_employee_supervisor FOREIGN KEY (Super_ssn) REFERENCES employee(Ssn)
);

CREATE TABLE departament (
    Dname VARCHAR(30) NOT NULL,
    Dnumber INT NOT NULL,
    Mgr_ssn CHAR(9) NOT NULL,
    Mgr_start_date DATE,
    Dept_create_date DATE,
    CONSTRAINT pk_departament PRIMARY KEY (Dnumber),
    CONSTRAINT uq_departament_name UNIQUE (Dname),
    CONSTRAINT fk_departament_manager FOREIGN KEY (Mgr_ssn) REFERENCES employee(Ssn)
);

ALTER TABLE employee
    ADD CONSTRAINT fk_employee_department FOREIGN KEY (Dno) REFERENCES departament(Dnumber);

CREATE TABLE dept_locations (
    Dnumber INT NOT NULL,
    Dlocation VARCHAR(30) NOT NULL,
    CONSTRAINT pk_dept_locations PRIMARY KEY (Dnumber, Dlocation),
    CONSTRAINT fk_location_department FOREIGN KEY (Dnumber) REFERENCES departament(Dnumber)
);

CREATE TABLE project (
    Pname VARCHAR(30) NOT NULL,
    Pnumber INT NOT NULL,
    Plocation VARCHAR(30),
    Dnum INT NOT NULL,
    CONSTRAINT pk_project PRIMARY KEY (Pnumber),
    CONSTRAINT uq_project_name UNIQUE (Pname),
    CONSTRAINT fk_project_department FOREIGN KEY (Dnum) REFERENCES departament(Dnumber)
);

CREATE TABLE works_on (
    Essn CHAR(9) NOT NULL,
    Pno INT NOT NULL,
    Hours DECIMAL(5,1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_works_on PRIMARY KEY (Essn, Pno),
    CONSTRAINT fk_works_employee FOREIGN KEY (Essn) REFERENCES employee(Ssn),
    CONSTRAINT fk_works_project FOREIGN KEY (Pno) REFERENCES project(Pnumber)
);

CREATE TABLE dependent (
    Essn CHAR(9) NOT NULL,
    Dependent_name VARCHAR(30) NOT NULL,
    Sex CHAR(1),
    Bdate DATE,
    Relationship VARCHAR(20),
    CONSTRAINT pk_dependent PRIMARY KEY (Essn, Dependent_name),
    CONSTRAINT fk_dependent_employee FOREIGN KEY (Essn) REFERENCES employee(Ssn)
);
