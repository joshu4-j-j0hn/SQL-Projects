create database bookshop;
CREATE TABLE books 
	(
		book_id INT NOT NULL AUTO_INCREMENT,
		title VARCHAR(100),
		author_fname VARCHAR(100),
		author_lname VARCHAR(100),
		released_year INT,
		stock_quantity INT,
		pages INT,
		PRIMARY KEY(book_id)
	);

INSERT INTO books (title, author_fname, author_lname, released_year, stock_quantity, pages)
VALUES
('The Namesake', 'Jhumpa', 'Lahiri', 2003, 32, 291),
('Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
('American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
('Interpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
('A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
('The Circle', 'Dave', 'Eggers', 2013, 26, 504),
('The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
('Just Kids', 'Patti', 'Smith', 2010, 55, 304),
('A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
('Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
('What We Talk About When We Talk About Love: Stories', 'Raymond', 'Carver', 1981, 23, 176),
("Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
('White Noise', 'Don', 'DeLillo', 1985, 49, 320),
('Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
('Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
('Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343);

select * from books;
select concat( author_fname, ' ', author_lname) as 'author_name' from books;
select concat_ws( ' ', author_fname, author_lname) as 'author name' from books;
select substring(author_lname, 1, 1) as 'last_intial', author_lname  from books;
select concat( substring(title,1, 10),'...') as 'short title' from books;
SELECT 
    CONCAT_WS('.',
            SUBSTRING(author_fname, 1, 1),
            SUBSTRING(author_lname, 1, 1)) AS 'initials'
FROM
    books;
select replace( title, ' ', '-') from books;
SELECT CONCAT(author_lname, ' is ', CHAR_LENGTH(author_lname), ' characters long') as 'length' FROM books;
SELECT 
    CONCAT('I lOVE ', UPPER(title), '!!!') AS 'fan' from books;
SELECT REVERSE(UPPER('why does my cat look at me with such hatred'));
SELECT 
    REPLACE(title, ' ', '->') AS title
FROM
    books;
SELECT 
    author_lname AS forwards, REVERSE(author_lname) AS backwards
FROM
    books;
SELECT 
    CONCAT(UPPER(author_fname),
            ' ',
            UPPER(author_lname)) AS 'full name in caps'
FROM
    books;
SELECT 
    CONCAT(title,
            ' was released in ',
            released_year) AS 'blurb'
FROM
    books;
SELECT 
    title, LENGTH(title) AS 'character count'
FROM
    books;
SELECT 
    CONCAT(SUBSTR(title, 1, 10), '...') AS 'short title',
    CONCAT(author_lname, ',', author_fname),
    CONCAT(stock_quantity, ' in stock')
FROM
    books;
INSERT INTO books
    (title, author_fname, author_lname, released_year, stock_quantity, pages)
    VALUES ('10% Happier', 'Dan', 'Harris', 2014, 29, 256), 
           ('fake_book', 'Freida', 'Harris', 2001, 287, 428),
           ('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);
select * from books order by released_year desc; 
select * from books order by author_fname,released_year,pages ; 
select title from books where title like '%Stories%';
select title,pages from books order by pages desc limit 1;
select concat(title,' - ',released_year) as summary from books order by released_year desc limit 3;
select title,author_lname from books where author_lname like '% %';
select title,released_year, stock_quantity from books order by stock_quantity limit 3;
select title,author_lname from books order by author_lname,title ;
SELECT 
    CONCAT('MY FAVOURITE AUTHOR IS ',
            UPPER(author_fname),
            ' ',
            UPPER(author_lname),
            '!') AS 'yell'
FROM
    books;
select count(*) from books where title like '%the%';
INSERT INTO books
    (title, author_fname, author_lname, released_year, stock_quantity, pages)
    VALUES ('10% Happier', 'Dan', 'Harris', 2014, 29, 256), 
           ('fake_book', 'Freida', 'Harris', 2001, 287, 428),
           ('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);
select * from books;
delete from books where book_id >19;
select * from books;
select author_lname, count(*) as books_written from books group by author_lname order by books_written desc;
select min(author_lname), min(title) from books ;
select title, pages from books where pages = (select min(pages) from books); 
select concat(author_fname, ' ', author_lname) as author, count(*) from books group by author;
select author_lname, max(released_year) from books group by author_lname;
select count(*) from books;
select released_year,count(title)as 'number of books'  from books group by released_year;
select sum(stock_quantity) from books;
select concat(author_fname, ' ', author_lname) as author, avg(released_year) from books group by author;
SELECT 
    CONCAT(author_fname, ' ', author_lname) AS author,
    MAX(pages) AS longest_book
FROM
    books
WHERE
    pages = (SELECT 
            MAX(pages)
        FROM
            books)
GROUP BY author;
select released_year, count(title) as '# books', avg(pages) from books group by released_year order by released_year;
CREATE TABLE people (
	name VARCHAR(100),
    birthdate DATE,
    birthtime TIME,
    birthdt DATETIME
);

 
INSERT INTO people (name, birthdate, birthtime, birthdt)
VALUES ('Elton', '2000-12-25', '11:00:00', '2000-12-25 11:00:00'),
		('Lulu', '1985-04-11', '9:45:10', '1985-04-11 9:45:10'),
		('Juan', '2020-08-15', '23:59:00', '2020-08-15 23:59:00');
        
insert into people (name, birthdate, birthtime, birthdt)
values ('Hazel', CURDATE(), CURTIME(), NOW());
select birthdate, date_add(birthdate, interval 18 year), yeardiff(date_add(birthdate, interval 18 year), birthdate) from people; 

create table captions( text varchar(150), created_at timestamp default current_timestamp, updated_at timestamp on update current_timestamp);
insert into captions(text) values('hello');
select * from captions;
select * from captions where text = 'hello';


SELECT DATE_FORMAT(NOW(), '%M %D at %k:%i');
SELECT DAYNAME(NOW());
create table tweets_table( username varchar(20), tweet varchar(150),  tweet_time  timestamp default current_timestamp);
describe  tweets_table;
drop table tweets_table;
select title, pages  from books where length(title)>20 and pages>1000;
SELECT 
    title, released_year
FROM
    books
WHERE
    released_year >= 2000
        AND released_year % 2 != 0;
select title, released_year, case when released_year >=2000 then 'modern lit' else '20th century lit' end as genre from books;
SELECT 
    title,
    released_year,
    CASE
        WHEN stock_quantity BETWEEN 0 AND 40 THEN '*'
        WHEN stock_quantity BETWEEN 41 AND 70 THEN '**'
        WHEN stock_quantity BETWEEN 71 AND 100 THEN '***'
        ELSE '****'
    END AS 'stocks'
FROM
    books;
select * from books where released_year >1980;
select * from books where author_lname= 'Eggers' or author_lname = ' Chabon';
select * from books where author_lname= 'Lahiri' and released_year>2000;
select * from books where pages between 100 and 200;
select title, concat(author_fname, ' ', author_lname) as author from books where author_lname like 'C%' OR author_lname like 'S%';
select title, concat(author_fname, ' ', author_lname) as author from books where substr(author_lname,1,1) in ('C', 'S');
select title, author_lname, case when title like '%stories%' then 'Short Stories' when title = 'Just Kids' or title ='A Heartbreaking Work' then 'Memoir' else 'Novel' end as 'TYPE' from books;
select author_lname,count(title) from books group by author_lname;
SELECT 
    author_fname,
    author_lname,
    CASE
        WHEN COUNT(*) = 1 THEN CONCAT(COUNT(*), ' book')
        ELSE CONCAT(COUNT(*), ' books')
    END AS count
FROM
    books
WHERE
    author_lname IS NOT NULL
GROUP BY author_lname , author_fname;
create table users (username varchar(120) not null, age int constraint age_constraint check (age >=0));
alter table users modify username varchar(120) not null default 'bombaclatt';
describe table users;
select * from users;
insert into users (age) values (50);
create table customers( id int primary key auto_increment, first_name varchar(50), last_name varchar(50), email varchar(50));
drop table customers;
create database shop;
use shop;
create table orders(id int primary key auto_increment,order_date date, amount decimal(8,2), customer_id int,FOREIGN KEY (customer_id) REFERENCES customers(id)
);
INSERT INTO customers (first_name, last_name, email) 
VALUES ('Boy', 'George', 'george@gmail.com'),
       ('George', 'Michael', 'gm@gmail.com'),
       ('David', 'Bowie', 'david@gmail.com'),
       ('Blue', 'Steele', 'blue@gmail.com'),
       ('Bette', 'Davis', 'bette@aol.com');
       
       
INSERT INTO orders (order_date, amount, customer_id)
VALUES ('2016-02-10', 99.99, 1),
       ('2017-11-11', 35.50, 1),
       ('2014-12-12', 800.67, 2),
       ('2015-01-03', 12.50, 2),
       ('1999-04-11', 450.25, 5);
       
select * from customers;
select * from orders;
select * from customers join orders on orders.customer_id = customers.id; 
select first_name, last_name, sum(amount) as total from customers join orders on orders.customer_id = customers.id group by first_name, last_name order by total;
select first_name, last_name, ifnull(sum(amount),0) from customers left join orders on orders.customer_id = customers.id group by first_name, last_name;

create table students(id int primary key auto_increment, first_name varchar(100));
create table paper(title varchar(200), grade varchar(10), student_id int,foreign key (student_id) references students(id));
INSERT INTO students (first_name) VALUES 
('Caleb'), ('Samantha'), ('Raj'), ('Carlos'), ('Lisa');
 
INSERT INTO paper (student_id, title, grade ) VALUES
(1, 'My First Book Report', 60),
(1, 'My Second Book Report', 75),
(2, 'Russian Lit Through The Ages', 94),
(2, 'De Montaigne and The Art of The Essay', 98),
(4, 'Borges and Magical Realism', 89);

alter table paper modify grade int;
select * from students; 
select first_name, title, grade from students join paper on students.id = paper.student_id order by grade desc;
select first_name, ifnull(title, 'MISSING'), ifnull(grade,0) from students left join paper on students.id = paper.student_id  ;
select first_name, ifnull(avg(grade),0) as average from students left join paper on students.id = paper.student_id group by first_name order by average desc;
select first_name, ifnull(avg(grade),0) as average, case when ifnull(avg(grade),0) >= 75 then 'PASSING' else 'FAILING' end as passing_status from students left join paper on students.id = paper.student_id group by first_name order by average desc;

create database tv_db;
use tv_db;
create table reviewers (id int primary key auto_increment, first_name varchar(150) not null, last_name varchar(150) not null);
create table series(id int primary key auto_increment, title varchar(150), released_year year); 
alter table series add column genre varchar(100);
create table reviews (id int primary key auto_increment, rating decimal(2,1), series_id int, reviewer_id int, foreign key (series_id) references series(id), foreign key (reviewer_id) references reviewers(id));
INSERT INTO series (title, released_year, genre) VALUES
    ('Archer', 2009, 'Animation'),
    ('Arrested Development', 2003, 'Comedy'),
    ("Bob's Burgers", 2011, 'Animation'),
    ('Bojack Horseman', 2014, 'Animation'),
    ("Breaking Bad", 2008, 'Drama'),
    ('Curb Your Enthusiasm', 2000, 'Comedy'),
    ("Fargo", 2014, 'Drama'),
    ('Freaks and Geeks', 1999, 'Comedy'),
    ('General Hospital', 1963, 'Drama'),
    ('Halt and Catch Fire', 2014, 'Drama'),
    ('Malcolm In The Middle', 2000, 'Comedy'),
    ('Pushing Daisies', 2007, 'Comedy'),
    ('Seinfeld', 1989, 'Comedy'),
    ('Stranger Things', 2016, 'Drama');
 
 
INSERT INTO reviewers (first_name, last_name) VALUES
    ('Thomas', 'Stoneman'),
    ('Wyatt', 'Skaggs'),
    ('Kimbra', 'Masters'),
    ('Domingo', 'Cortes'),
    ('Colt', 'Steele'),
    ('Pinkie', 'Petit'),
    ('Marlon', 'Crafford');
    
 
INSERT INTO reviews(series_id, reviewer_id, rating) VALUES
    (1,1,8.0),(1,2,7.5),(1,3,8.5),(1,4,7.7),(1,5,8.9),
    (2,1,8.1),(2,4,6.0),(2,3,8.0),(2,6,8.4),(2,5,9.9),
    (3,1,7.0),(3,6,7.5),(3,4,8.0),(3,3,7.1),(3,5,8.0),
    (4,1,7.5),(4,3,7.8),(4,4,8.3),(4,2,7.6),(4,5,8.5),
    (5,1,9.5),(5,3,9.0),(5,4,9.1),(5,2,9.3),(5,5,9.9),
    (6,2,6.5),(6,3,7.8),(6,4,8.8),(6,2,8.4),(6,5,9.1),
    (7,2,9.1),(7,5,9.7),
    (8,4,8.5),(8,2,7.8),(8,6,8.8),(8,5,9.3),
    (9,2,5.5),(9,3,6.8),(9,4,5.8),(9,6,4.3),(9,5,4.5),
    (10,5,9.9),
    (13,3,8.0),(13,4,7.2),
    (14,2,8.5),(14,3,8.9),(14,4,8.9);

select title, rating from series join reviews on series.id = reviews.series_id;
select title,round(avg(rating),2) as average from series join reviews on series.id = reviews.series_id group by title order by average desc;
select first_name, last_name, rating from reviewers join reviews on reviewers.id = reviews.reviewer_id;
select title as unreviewed_series from series left join reviews on series.id = reviews.series_id where rating is NULL ;
select genre,round(avg(rating),2) as average from series join reviews on series.id = reviews.series_id group by genre;
SELECT 
    first_name,
    last_name,
    IFNULL(COUNT(rating), 0) AS count,
    IFNULL(MIN(rating), 0) AS min,
    IFNULL(MAX(rating), 0) AS max,
    ROUND(IFNULL(AVG(rating), 0), 2) AS average,
    CASE
        WHEN COUNT(rating) >= 10 THEN 'POWERUSER'
        WHEN COUNT(rating) IS NULL THEN 'INACTIVE'
        ELSE 'ACTIVE'
    END AS 'STATUS'
FROM
    reviewers
        LEFT JOIN
    reviews ON reviewers.id = reviews.reviewer_id
GROUP BY first_name , last_name;
SELECT 
    first_name,
    last_name,
    COUNT(rating) AS count,
    IFNULL(MIN(rating), 0) AS min,
    IFNULL(MAX(rating), 0) AS max,
    ROUND(IFNULL(AVG(rating), 0), 2) AS average,
    IF(COUNT(rating) > 0,
        'ACTIVE',
        'INACTIVE') AS status
FROM
    reviewers
        LEFT JOIN
    reviews ON reviewers.id = reviews.reviewer_id
GROUP BY first_name , last_name;
select series.title, reviews.rating, concat(reviewers.first_name,' ', reviewers.last_name) as reviewer from series join reviews on series.id = reviews.series_id join reviewers on reviewers.id = reviews.reviewer_id; 
create view full_review as select title, released_year, genre, rating, first_name, last_name from reviews join series on series.id= reviews.series_id join reviewers on reviewers.id = reviews.reviewer_id;
select * from full_review;
select title, avg(rating), count(rating) as review_count from full_review group by title having count(rating) > 1 order by review_count desc ;
select title, count(rating) from full_review group by title with rollup;
select released_year, genre, avg(rating) from full_review group by released_year, genre with rollup;


 CREATE TABLE employees (
    emp_no INT PRIMARY KEY AUTO_INCREMENT,
    department VARCHAR(20),
    salary INT
);
INSERT INTO employees (department, salary) VALUES
('engineering', 80000),
('engineering', 69000),
('engineering', 70000),
('engineering', 103000),
('engineering', 67000),
('engineering', 89000),
('engineering', 91000),
('sales', 59000),
('sales', 70000),
('sales', 159000),
('sales', 72000),
('sales', 60000),
('sales', 61000),
('sales', 61000),
('customer service', 38000),
('customer service', 45000),
('customer service', 61000),
('customer service', 40000),
('customer service', 31000),
('customer service', 56000),
('customer service', 55000);
select emp_no,department, salary, round(avg(salary) over(partition by department),2) from employees;
select emp_no,department, salary, round(sum(salary) over(partition by department order by salary),2) from employees;
select emp_no,department, salary, rank() over(partition by department order by salary desc) as department_ranking, rank() over(order by salary desc) as overall_ranking from employees order by department ;
select emp_no,department, salary, ntile(5) over(partition by department order by salary desc) as dept_quart, ntile(5) over(order by salary desc) as quart from employees;
select emp_no,department, salary,first_value(emp_no) over(order by salary desc) from employees;
select emp_no, department, salary,salary - lag(salary) over(order by department,salary desc) from employees;
select emp_no, department, salary,lead(salary) over(order by department,salary desc) from employees;



create database instagram;
use instagram;
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);
CREATE TABLE photos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    image_url VARCHAR(255) UNIQUE NOT NULL,
    user_id int not null,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);
CREATE TABLE commments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    comment_text VARCHAR(255) NOT NULL,
    user_id INT NOT NULL,
    photo_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (user_id)
        REFERENCES users (user_id),
    FOREIGN KEY (photo_id)
        REFERENCES photos (id)
);
CREATE TABLE likes (
    user_id INT NOT NULL,
    photo_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (user_id)
        REFERENCES users (user_id),
    FOREIGN KEY (photo_id)
        REFERENCES photos (id),
    PRIMARY KEY (user_id , photo_id)
);
CREATE TABLE follows (
    follower_id INT NOT NULL,
    followee_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (follower_id)
        REFERENCES users (user_id),
    FOREIGN KEY (followee_id)
        REFERENCES users (user_id),
    PRIMARY KEY (follower_id , followee_id)
);
CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tag_name VARCHAR(255) UNIQUE NOT NULL,
    created_At TIMESTAMP DEFAULT NOW()
);
CREATE TABLE photo_tags (
    photo_id INT NOT NULL,
    tag_id INT NOT NULL,
    FOREIGN KEY (tag_id)
        REFERENCES tags (id),
    FOREIGN KEY (photo_id)
        REFERENCES photos (id),
    PRIMARY KEY (tag_id , photo_id)
);

