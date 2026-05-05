create database depa;
use depa;
CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR( 100)
);
-- Bằng Hóa đơn (Kết nói bệnh nhân và khoa)
CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)
);
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255),
    Dept_ID INT,
    foreign key(Dept_ID) references Departments(Dept_ID),
    Invoice_ID INT,
    foreign key(Invoice_ID) references  Invoices(Invoice_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
    (1, 'Minh Thu', 30, 101, 'Negative', 'None'),
    (2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
    (3, 'Cao Cường', 25, 103, 'Negative', 'None');
INSERT INTO Departments VALUES (1, 'Nội' ), (2, 'Ngoại' );
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2,
1000.00);

-- Tạo View tên Department_Revenue_View hiển thị: Tên khoa, Tổng số bệnh nhân, Tổng doanh thu
create view Department_Revenue_View as (
	select d.Dept_Name, sum(p.Patient_ID) as tong_so_benh_nhan, sum(Amount) as tong_doanh_thu from Patients as p
    inner join Invoices as i
    on p.Invoice_ID = i.Invoice_ID
    inner join Departments as d
    on p. Dept_ID = d. Dept_ID
    group by d.Dept_Name
);