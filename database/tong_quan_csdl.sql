create database java_0826;
use java_0826;
create table sinh_vien(
 id int primary key auto_increment, -- mỗi một table phải có 1 khoá chính (primary key) : khoá chính
 `name` varchar(250),
  age int check (age>=18) default 18,
 birthday date,
 class_id int,
 foreign key(class_id) references lop_hoc(id)
);
-- create table lop_hoc(
-- id int primary key,
-- `name` varchar(10)
-- ); 
-- create table lop_hoc(
-- id int,
-- primary key (id),
-- `name` varchar(10)
-- ); 
create table lop_hoc(
id int,
`name` varchar(10)
); 
alter table lop_hoc add primary key(id);

select * from lop_hoc;
-- READ lấy dữ liệu;
select * from sinh_vien; 
-- CREATE thêm mới
insert into sinh_vien(id,`name`,age,birthday) values
(1,'chánh',41,'1984-03-02'),
(2,'chánh',41,'1984-03-02'),
(3,'chánh',41,'1984-03-02'),
(4,'chánh',41,'1984-03-02'),
(5,'chánh',41,'1984-03-02');
insert into sinh_vien(`name`,age,birthday) values
('chánh',41,'1984-03-02');
-- UPDATE : sửa dữ liệu
update sinh_vien set `name`= 'chánh1' where id =1;
delete from sinh_vien where id >=2 and id <= 4;
drop table sinh_vien;

alter table sinh_vien add column class_id int;
alter table sinh_vien add foreign key(class_id) references lop_hoc(id);

select sv.id, sv.name as ten_sv, lh.name as ten_lop_hoc
from sinh_vien sv  join lop_hoc lh on  sv.class_id = lh.id ;


