-- single line comments are represented with double hyphen and space
/*
multiline comments are represented with */

-- create database instagramdb;
-- drop database instagramdb;
create database instagram;
show databases;
use instagram; -- use instagram is used to select the database to create tables


/*syntax to create a table
create table tablename(
colname datatype constraint,
colname datatype constraint,
colname datatype constraint
);

Datatypes in SQL:
1.Integer datatype: int, bigint, tinyint, decimal(10,2), float, double, boolean
2.String datatype: char, varchar, text, enum
char: used for fixed no.of characters
varchar: used when we have variance in characters
enum: it is a predefined list
3.datetime datatype: date,time,datetime,timestamp

Constraints:
1.primary key: it should be unique and not null
2.foreign key
3.unique
4.not null
5.default
6.check: access values based on conditions
*/

-- SQL is case insensitive

create table users(
userid int primary key auto_increment,
username varchar(25) unique not null,
fullname varchar(25) not null,
email varchar(50) not null,
password varchar(50),
isverified boolean default False,
createdat datetime default current_timestamp,
check(length(password)>=8)
);

describe users;
select * from users;


create table posts(
postid int primary key,
userid int not null,
caption text,
imageurl varchar(225) not null,
likescount int default 0,
createdat datetime default current_timestamp,
foreign key (userid) references users(userid)
);

describe posts;
select * from posts;


create table comments(
commentid int primary key,
postid int not null,
userid int not null,
commenttext varchar(255) not null,
createdat datetime default current_timestamp,
foreign key (postid) references posts(postid),
foreign key (userid) references users(userid)
);

select * from comments;

create table likes(
likeid int primary key,
postid int not null,
userid int not null,
likedat datetime default current_timestamp,
foreign key (postid) references posts(postid),
foreign key (userid) references users(userid)
);

