create database ss10;
use ss10;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    room_number INT,
    hiv_status VARCHAR(50),
    mental_health_history VARCHAR(255)
);

INSERT INTO patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

create view Reception_Patient_View as
select Patient_ID, Full_Name, Age, Room_Number from patients
where age >= 0 WITH CHECK OPTION;

drop view Reception_Patient_View;

select * from Reception_Patient_View;

update Reception_Patient_View
set age = -99
where patient_id = 1;
