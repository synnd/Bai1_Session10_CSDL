CREATE TABLE Patients (
	Patient_ID INT PRIMARY KEY,
	Full_Name VARCHAR(100),
	Age INT,
	Room_Number INT,
	HIV_Status VARCHAR(50),
	Mental_Health_History VARCHAR(255)
);
-- Chèn một số dữ liệu
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 182, 'Positive', 'Anxiety'),
(3, 'Cao Cương', 25, 103, 'Negative', 'None');

create view Patient_Public_View  as
select Patient_ID, Full_Name ,Age, Room_Number
from Patients
where Age >= 0
with check option;

select *from Patient_Public_View;

-- test lỗi
-- cập nhật sai 
update Patient_Public_View
set Age = -5
where Patient_ID = 1;
-- cập nhật đúng
update Patient_Public_View
set Age = 35
where Patient_ID = 1;
