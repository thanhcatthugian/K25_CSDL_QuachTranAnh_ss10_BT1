drop database if exists ss10b1;
create database ss10b1;
use ss10b1;

create table patients(
patient_id int primary key auto_increment,
full_name varchar(100) not null,
age int not null,
room_number int not null,
hiv_status varchar(50)not null,
mental_health_history varchar(255) not null
);

insert into patients (full_name,age,room_number,hiv_status,mental_health_history)
values
('Minh Thu',38,101,'Negative','None'),
('Hồng Vân',40,102,'Positive','Anxiety'),
('Cao Cường',25,103,'Negative','None');

create or replace view Reception_Patient_View as
select patient_id,full_name,age,room_number
from patients
where age > 0
with check option;


select * from Reception_Patient_View;

update Reception_Patient_View
set age = 0
where patient_id = 1;

