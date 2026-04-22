create table students(
	id int primary key,
    name varchar(255),
    classid varchar(10),
    score int
);
INSERT INTO students (ID, Name, ClassId, Score) VALUES
(1, 'Nguyen Van A', 'A1', 8),
(2, 'Tran Thi B', 'A1', 9),
(3, 'Le Van C', 'A2', 5),
(4, 'Pham Thi D', 'A2', 6),
(5, 'Hoang Van E', 'A3', 10);
select * from students
where score > (select avg(score) from students);
select classid,score from students
group by classid ,score
having score > (select avg(score * 1.2) as avg_ from students);