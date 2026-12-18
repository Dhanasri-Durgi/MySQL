use instagram;
select * from usersinfo;

-- inserting one row
insert into usersinfo value("1","dhanasri","Dhanasri","dhanasri@gmail.com","dhana@123",True,"2026-12-16 11:39");

-- insering multiple rows at a time
insert into usersinfo values
("2","sowmyasri","Sowmyasri","sowmyasri@gmail.com","sowmya@123",True,"2026-12-16 11:40"),
("3","hymasri","Hymasri","hymasri@gmail.com","hyma@123",True,"2026-12-16 11:41");

-- inserting values for single row of only selected columns
-- the values for the remaining columns will be taken based on their default values or auto_increment condition
insert into usersinfo(user_name,fullname,email,password) 
value("shivaneela","Shivaneela","shiva@gmail.com","shiva@123");

-- inserting values for multiple rows of only selected columns
insert into usersinfo(user_name,fullname,email,password) 
values("vigneswari","Vigneswari","vigneswari@gmail.com","vigneswari@123"),
("srija","Srija","srija@gmail.com","srija@123");


-- updating single values
update usersinfo set isverified = True
where userid=5;

update usersinfo set password="shivaneela@123" where userid=4;

-- updating whole table
update usersinfo set isverified = True; -- when we run this syntax we would get error 

select @@sql_safe_updates; -- then run this command we will see 1 as answer so set that to zero
set @@sql_safe_updates=0;  -- after running this command then run update command


delete from usersinfo where userid=5;
delete from usersinfo where username="dhanasri";
delete from usersinfo where isverified=True;

