create table employee(
    id serial primary key ,
    full_name varchar(100),
    department varchar(50),
    salary numeric(10,2),
    hire_date date
);
INSERT INTO employee
values (1,'nguyễn quang huy','maketing',20000000,'2023-4-15'),
       (2,'nguyên tiến quang', 'it',32000000,'2020-4-1'),
       (3,'trần duy hiếu','it',40000000,'2020-1-15'),
       (4,'nguyễn phúc hải','maketing',20000000,'2023-1-15'),
       (5,'hoàng minh an','it',23000000,'2023-12-31'),
       (6,'tạ minh hải','maketing',500000,'2026-6-15');
--2.Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update employee
set salary = salary*1.1
where department ilike 'it' ;
--3.Xóa nhân viên có mức lương dưới 6,000,000
delete
from employee e
where e.salary < 600000;
--4. Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
select e.id,e.full_name
from employee e
where e.full_name ilike '%an%';
--5. Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select e.id,e.full_name,e.hire_date
from employee e
where e.hire_date between '2023-01-01' and  '2023-12-31';