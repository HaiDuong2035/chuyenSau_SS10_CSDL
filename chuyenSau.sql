create database chuyenSau;
use chuyenSau;
create table patients (
	patient_id int primary key auto_increment,
	full_name varchar(100) not null,
	age int not null check(age >= 0),
	room_number int not null,
	hiv_status varchar(50),
	mental_health_history varchar(255)
);
insert into patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history) values
(1, 'Minh Thu', 30, 101, 'negative', 'none'),
(2, 'Hồng Vân', 40, 102, 'positive', 'anxiety'),
(3, 'Cao Cường', 25, 103, 'negative', 'none');
create table departments (
	dept_id int primary key auto_increment,
	dept_name varchar(100) not null
);
create table invoices (
	invoice_id int primary key auto_increment,
	patient_id int,
	dept_id int,
	amount decimal(10, 2) not null,
    foreign key (patient_id) references patients (patient_id),
    foreign key (dept_id) references departments (dept_id)
);
insert into departments values (1, 'nội'), (2, 'ngoại');
insert into invoices values (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1080.00);
create view department_revenue_view as
select d.dept_name, count(i.patient_id) as total_patients, sum(i.amount) as total_amount
from invoices i
join departments d on i.dept_id = d.dept_id
join patients p on p.patient_id = i.patient_id
group by d.dept_id;
select * from department_revenue_view;
update department_revenue_view
set total_amount = 500
where dept_name = 'nội';