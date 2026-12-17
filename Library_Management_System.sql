drop database if exists slibrary;
create database slibrary;
use slibrary;

-- category
create table Category(id int primary key auto_increment,
cname varchar(100) not null,description varchar(100));

-- books
create table books(id int primary key auto_increment,bname varchar(100
) not null,ISBN varchar(100) not null unique,pubdate date,copies int default 0,catid int not null,
foreign key(catid) references Category(id));

-- Branches
create table branches(id int primary key auto_increment,
brname varchar(30) not null ,address varchar(30) not null,
phone 
varchar(10) not null check(length(phone) >= 10));

-- members
create table members(
id int primary key auto_increment,
mname varchar(50) not null,
email varchar(100) not null unique,
phone varchar(100)
CHECK (LENGTH(phone) = 10),
doj date,
brid int not null,
foreign key(brid) references branches(id));


-- authors
create table authors(id int primary key auto_increment,
aname varchar(100),country varchar(100));

create table book_authors(
    id int primary key AUTO_INCREMENT,
    aid int not null,
    boid int not null,
    foreign key(aid) REFERENCES
    authors(id),
    foreign key(boid) REFERENCES
    books(id)
);

create table book_branches(
    bbid int primary key AUTO_INCREMENT,
    boid int not null,
    brid int not null,
    foreign key(boid) REFERENCES
    books(id),
    foreign key(brid) REFERENCES
    branches(id)
);
alter table book_branches add copies int;

create table borrowings(
    id int primary key AUTO_INCREMENT,
    boid int not null,
    brid int not null,
    meid int not null,
    borrow_date datetime default now(),
    return_date datetime,
    fine decimal(7, 2),
    actual_return_date datetime,
    foreign key(boid) REFERENCES
    books(id),
    foreign key(brid) REFERENCES
    branches(id),
    foreign key(meid) REFERENCES
    members(id)
);

insert into Category(id,cname,description) values
(1, 'Self Help', 'Books about personal growth and happiness.'),
(2, 'Spirituality', 'Books about inner peace and mindfulness.'),
(3, 'Finance', 'Books about money management and investing.'),
(4, 'Fiction', 'Books about imaginative stories and adventures.'),
(5, 'Productivity', 'Books about focus and time management.'),
(6, 'Philosophy', 'Books about life, happiness and human thinking.'),
(7, 'Biography', 'Books about the lives of famous people.');

insert into books(id,bname,isbn,pubdate,copies,Catid) 
values (1, 'Good Life Good Vibes', '5195004070913', '2024-01-15', 5, 1),
(2, 'Atomic Habits', '5195004070914', '2023-05-20', 15, 1),
(3, 'The Power of Now', '5195004070915', '2022-08-10', 20, 2),
(4, 'Rich Dad Poor Dad', '5195004070916', '2021-03-12', 25, 3),
(5, 'Think Like a Monk', '5195004070917', '2024-02-18', 30, 1),
(6, 'The Alchemist', '5195004070918', '2020-11-25', 7, 4),
(7, 'Deep Work', '5195004070919', '2023-07-14', 30, 5),
(8, 'Ikigai', '5195004070920', '2022-04-05', 19, 6),
(9, 'The Psychology of Money', '5195004070921', '2024-06-22', 15, 3),
(10, 'Wings of Fire', '5195004070922', '2021-09-30', 4, 7);

insert into branches(brname,address,phone)
values("slibrary","Kharghar sec2",6748936527),("slibrary","Panvel sec3",6748943527),
("slibrary","Airoli sec1",3458936527),("slibrary","Vashi sec1",6748678527),
("slibrary","Nerual MIDC",7728936527),("slibrary","Mahape shil phata",7698936527),
("slibrary","Juinagar sec1",9808936527),("slibrary","CBD Belapur sec15",6747736527),
("slibrary","Khandeshvar sec3",6744936527),("slibrary","Pen zhirali",6748936543);

INSERT INTO members (mname, email, phone, doj, brid)
VALUES
('amit mhatre', 'amit@123.gmail.com', '8787965432', '2022-06-22', 1),
('rahul patil', 'rahul@gmail.com', '8787965434', '2022-07-15', 2),
('priya sharma', 'priya@gmail.com', '8787965435', '2022-08-10', 3),
('rohit jadhav', 'rohit@gmail.com', '8787965436', '2022-09-25', 4),
('sneha more', 'sneha@gmail.com', '8787965437', '2022-10-12', 5),
('akash pawar', 'akash@gmail.com', '8787965438', '2022-11-05', 6),
('neha deshmukh', 'neha@gmail.com', '8787965439', '2023-01-18', 7),
('sagar shinde', 'sagar@gmail.com', '8787965440', '2023-03-20', 8),
('pooja naik', 'pooja@gmail.com', '8787965441', '2023-05-14', 9);

INSERT INTO authors VALUES
(1, 'Vex King', 'United Kingdom'),
(2, 'James Clear', 'United States'),
(3, 'Eckhart Tolle', 'Germany'),
(4, 'Robert Kiyosaki', 'United States'),
(5, 'Jay Shetty', 'United Kingdom'),
(6, 'Paulo Coelho', 'Brazil'),
(7, 'Cal Newport', 'United States'),
(8, 'Hector Garcia & Francesc Miralles', 'Spain'),
(9, 'Morgan Housel', 'United States'),
(10, 'APJ Abdul Kalam & Arun Tiwari', 'India');

INSERT INTO book_branches (boid, brid, copies) VALUES
(1, 1, 10), (1, 2, 5),                  -- Good Life Good Vibes
(2, 1, 8),  (2, 3, 6), (2, 4, 4),       -- Atomic Habits
(3, 1, 7),  (3, 2, 5),                  -- The Power of Now
(4, 2, 5),  (4, 5, 3),                  -- Rich Dad Poor Dad
(5, 1, 6),  (5, 3, 8),                  -- Think Like a Monk
(6, 3, 9),  (6, 4, 4),                  -- The Alchemist
(7, 1, 12), (7, 2, 8), (7, 3, 5),       -- Deep Work
(8, 2, 4),  (8, 5, 6),                  -- Ikigai
(9, 1, 20), (9, 2, 10), (9, 3, 10),     -- The Psychology of Money
(10, 3, 6), (10, 4, 5);                 -- Wings of Fire

INSERT INTO book_authors (aid, boid) VALUES
(1, 1),   -- Vex King -> Good Life Good Vibes
(2, 2),   -- James Clear -> Atomic Habits
(3, 3),   -- Eckhart Tolle -> The Power of Now
(4, 4),   -- Robert Kiyosaki -> Rich Dad Poor Dad
(5, 5),   -- Jay Shetty -> Think Like a Monk
(6, 6),   -- Paulo Coelho -> The Alchemist
(7, 7),   -- Cal Newport -> Deep Work
(8, 8),   -- Hector Garcia -> Ikigai
(9, 8),   -- Francesc Miralles -> Ikigai
(10, 9),  -- Morgan Housel -> The Psychology of Money
(10, 10); -- APJ Abdul Kalam -> Wings of Fire 

INSERT INTO borrowings
(boid, brid, meid, borrow_date, return_date, fine, actual_return_date)
VALUES
(1, 1, 1, '2024-01-05 10:00:00', '2024-01-19 10:00:00', NULL, '2024-01-18 15:00:00'),
(2, 1, 2, '2024-01-10 11:00:00', '2024-01-24 11:00:00', 2.50, '2024-01-26 12:00:00'),
(3, 2, 3, '2024-01-15 09:00:00', '2024-01-29 09:00:00', NULL, '2024-01-27 14:00:00'),
(4, 2, 4, '2024-01-20 13:00:00', '2024-02-03 13:00:00', NULL, NULL),
(5, 3, 5, '2024-02-01 10:00:00', '2024-02-15 10:00:00', 5.00, '2024-02-18 11:00:00'),
(6, 3, 6, '2024-02-05 12:00:00', '2024-02-19 12:00:00', NULL, '2024-02-17 10:00:00'),
(7, 1, 7, '2024-02-10 14:00:00', '2024-02-24 14:00:00', NULL, NULL),
(8, 2, 8, '2024-02-12 09:30:00', '2024-02-26 09:30:00', 3.75, '2024-02-28 15:00:00'),
(9, 3, 9, '2024-02-15 11:00:00', '2024-02-29 11:00:00', NULL, '2024-02-27 10:00:00'),
(10, 4, 1, '2024-02-20 10:00:00', '2024-03-05 10:00:00', NULL, NULL),
(1, 2, 2, '2024-03-01 09:00:00', '2024-03-15 09:00:00', NULL, '2024-03-14 13:00:00'),
(2, 3, 3, '2024-03-05 12:00:00', '2024-03-19 12:00:00', 6.00, '2024-03-22 11:00:00'),
(5, 4, 4, '2024-03-10 10:00:00', '2024-03-24 10:00:00', NULL, '2024-03-23 15:00:00'),
(7, 3, 5, '2024-03-15 14:00:00', '2024-03-29 14:00:00', NULL, NULL),
(9, 1, 6, '2024-03-20 11:00:00', '2024-04-03 11:00:00', 1.25, '2024-04-04 10:00:00'),
(3, 1, 7, '2024-04-01 09:00:00', '2024-04-15 09:00:00', NULL, '2024-04-13 12:00:00'),
(6, 3, 8, '2024-04-05 13:00:00', '2024-04-19 13:00:00', NULL, NULL),
(10, 4, 9, '2024-04-10 10:00:00', '2024-04-24 10:00:00', 4.50, '2024-04-27 11:00:00'),
(4, 5, 1, '2024-04-15 12:00:00', '2024-04-29 12:00:00', NULL, '2024-04-28 10:00:00'),
(8, 5, 2, '2024-04-20 14:00:00', '2024-05-04 14:00:00', NULL, NULL);

SELECT
    b.id,
    b.bname,
    c.cname,
    c.description
FROM books b
INNER JOIN Category c
ON b.catid = c.id;

select b.bname,c.cname,c.description from books b
inner join category c on b.catid=c.id;

-- question 1 answer
select b.bname, brr.borrow_date from borrowings brr 
inner join books b on brr.boid=b.id;


select b.bname,m.mname,brr.borrow_date,brr.return_date,brr.fine from borrowings brr
inner join books b on brr.boid=b.id inner join members m on brr.meid=m.id;

-- question 2 
SELECT
    b.bname,
    m.mname,
    brr.borrow_date,
    brr.return_date,
    brr.actual_return_date,
    brr.fine
FROM borrowings brr
INNER JOIN books b
    ON brr.boid = b.id
INNER JOIN members m
    ON brr.meid = m.id;
    
-- Question 3
select b.bname,m.mname,brr.borrow_date,brr.return_date as
 expected_return_date,brr.actual_return_date
 from borrowings brr
inner join books b on brr.boid=b.id inner join 
members m on brr.meid=m.id where brr.actual_return_date is null;

-- question 4
SELECT
    DATE_FORMAT(borrow_date, '%Y-%m') AS month,
    COUNT(*) AS issued_books,
    SUM(actual_return_date IS NOT NULL) AS returned_books,
    SUM(actual_return_date IS NULL) AS not_returned_books
FROM borrowings
GROUP BY DATE_FORMAT(borrow_date, '%Y-%m')
ORDER BY DATE_FORMAT(borrow_date, '%Y-%m');

-- Qustion 5
select m.id,m.mname, count(brr.boid) as Total_borrowed_books from members m
 inner join 
borrowings brr on m.id=brr.meid 
group by m.id,m.mname
order by total_borrowed_books desc;

-- 6) The top 10 most borrowed books in the library
-- Create a query to identify the most frequently borrowed books ranked by borrow count.

select b.bname as Top_10 from books b
inner join borrowings brr on brr.boid=b.id;

SELECT
    b.id,
    b.bname,
    COUNT(brr.boid) AS borrow_count
FROM books b
INNER JOIN borrowings brr
    ON b.id = brr.boid
GROUP BY
    b.id,
    b.bname
ORDER BY
    borrow_count DESC
LIMIT 15;


set sql_safe_updates=0;
update borrowings set boid=1 where borrow_date='2024-03-05 12:00:00'; 
set sql_safe_updates=1;


-- 7 Trigger
DELIMITER $$

CREATE TRIGGER prevent_duplicate_borrow
BEFORE INSERT ON borrowings
FOR EACH ROW

BEGIN

    IF EXISTS (
        SELECT 1
        FROM borrowings
        WHERE boid = NEW.boid
        AND meid = NEW.meid
        AND actual_return_date IS NULL
    )
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This member has already borrowed this book and not returned it';
    END IF;

END $$

DELIMITER ;

-- EXTEND THE PROJECT

-- Membership type

CREATE TABLE Membership_Types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(20),
    max_books INT,
    max_days INT,
    max_renewals INT
);

INSERT INTO Membership_Types
(type_name, max_books, max_days, max_renewals)
VALUES
('Bronze', 2, 7, 1),
('Silver', 4, 14, 2),
('Gold', 6, 21, 3);

ALTER TABLE members
ADD membership_type_id INT DEFAULT 1,
ADD membership_status VARCHAR(20) DEFAULT 'ACTIVE',
ADD CONSTRAINT fk_membership foreign key (membership_type_id) references Membership_Types(id);

SELECT * FROM members;
SELECT * FROM Membership_Types;

-- adding fine

CREATE TABLE Fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    borrowing_id INT NOT NULL,
    fine_amount DECIMAL(10,2) NOT NULL,
    daily_rate DECIMAL(7,2) DEFAULT 10,
    overdue_days INT NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'UNPAID',

    FOREIGN KEY (borrowing_id)
    REFERENCES borrowings(id)
);

DESC Fines;

CREATE TABLE Book_Category (
    book_id INT NOT NULL,
    category_id INT NOT NULL,

    PRIMARY KEY (book_id, category_id),

    FOREIGN KEY (book_id) REFERENCES books(id),

    FOREIGN KEY (category_id) REFERENCES Category(id)
);

INSERT INTO Book_Category (book_id, category_id)
VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 5),
(3, 2),
(4, 3),
(5, 1),
(5, 2),
(6, 4),
(7, 5),
(8, 6),
(8, 2),
(9, 3),
(10, 7);

SELECT
    b.bname,
    c.cname
FROM books b
INNER JOIN Book_Category bc
    ON b.id = bc.book_id
INNER JOIN Category c
    ON bc.category_id = c.id;
    
ALTER TABLE borrowings
ADD renewal_count INT DEFAULT 0;

SELECT id, boid, meid, renewal_count
FROM borrowings;

-- Task 1
SELECT
    m.id,
    m.mname,
    mt.type_name
FROM members m
INNER JOIN Membership_Types mt
ON m.membership_type_id = mt.id;

UPDATE members
SET membership_type_id = 3
WHERE id IN (1, 2, 3);

UPDATE members
SET membership_type_id = 2
WHERE id IN (4, 5, 6);

SELECT
    m.id,
    m.mname,
    COUNT(brr.id) AS currently_borrowed
FROM members m
LEFT JOIN borrowings brr
    ON m.id = brr.meid
    AND brr.actual_return_date IS NULL
GROUP BY m.id, m.mname;

SELECT * FROM Fines;
SELECT COUNT(*) FROM Fines;

SELECT
    m.id,
    m.mname,
    COALESCE(SUM(
        CASE
            WHEN f.payment_status = 'UNPAID'
            THEN f.fine_amount
            ELSE 0
        END
    ), 0) AS unpaid_fines
FROM members m
LEFT JOIN borrowings brr
    ON m.id = brr.meid
LEFT JOIN Fines f
    ON brr.id = f.borrowing_id
GROUP BY m.id, m.mname;

INSERT INTO Fines
(borrowing_id, fine_amount, daily_rate, overdue_days, payment_status)
VALUES
(2, 20, 10, 2, 'UNPAID'),
(5, 30, 10, 3, 'UNPAID'),
(8, 20, 10, 2, 'UNPAID');


-- TASK 2
SELECT
    id,
    boid,
    meid,
    return_date,
    actual_return_date,
    DATEDIFF(
        COALESCE(actual_return_date, NOW()),
        return_date
    ) AS overdue_days
FROM borrowings
WHERE DATEDIFF(
    COALESCE(actual_return_date, NOW()),
    return_date
) > 0;

SELECT
    id,
    boid,
    meid,
    DATEDIFF(
        COALESCE(actual_return_date, NOW()),
        return_date
    ) AS overdue_days,

    DATEDIFF(
        COALESCE(actual_return_date, NOW()),
        return_date
    ) * 10 AS fine_amount

FROM borrowings

WHERE DATEDIFF(
    COALESCE(actual_return_date, NOW()),
    return_date
) > 0;


SELECT
    fine_id,
    borrowing_id,
    fine_amount,
    CASE
        WHEN payment_status = 'PAID' THEN 'Paid'
        ELSE 'Unpaid'
    END AS status
FROM Fines;

SELECT
    m.id,
    m.mname,
    SUM(f.fine_amount) AS total_unpaid_fines
FROM members m
INNER JOIN borrowings brr
    ON m.id = brr.meid
INNER JOIN Fines f
    ON brr.id = f.borrowing_id
WHERE f.payment_status = 'UNPAID'
GROUP BY m.id, m.mname
HAVING SUM(f.fine_amount) > 20;

-- TASK 3
SELECT
    m.id,
    m.mname,
    mt.type_name,
    mt.max_books,
    COUNT(brr.id) AS currently_borrowed

FROM members m

INNER JOIN Membership_Types mt
    ON m.membership_type_id = mt.id

LEFT JOIN borrowings brr
    ON m.id = brr.meid
    AND brr.actual_return_date IS NULL

GROUP BY
    m.id,
    m.mname,
    mt.type_name,
    mt.max_books;
    
-- TASK 4
UPDATE borrowings
SET renewal_count = 1
WHERE id = 2;

UPDATE borrowings
SET renewal_count = 2
WHERE id = 5;

UPDATE borrowings
SET renewal_count = 3
WHERE id = 8;

SELECT
    brr.id AS borrowing_id,
    b.bname,
    m.mname,
    brr.renewal_count
FROM borrowings brr
INNER JOIN books b
    ON brr.boid = b.id
INNER JOIN members m
    ON brr.meid = m.id
WHERE brr.renewal_count > 0;

DESC Membership_Types;

SELECT
    m.mname,
    mt.type_name,
    brr.id AS borrowing_id,
    brr.renewal_count,
    mt.max_renewals
FROM borrowings brr
INNER JOIN members m
    ON brr.meid = m.id
INNER JOIN Membership_Types mt
    ON m.membership_type_id = mt.id
WHERE brr.renewal_count > mt.max_renewals;


SELECT
    c.id,
    c.cname,
    COUNT(brr.id) AS total_borrows
FROM Category c

LEFT JOIN Book_Category bc
    ON c.id = bc.category_id

LEFT JOIN borrowings brr
    ON bc.book_id = brr.boid

GROUP BY
    c.id,
    c.cname

ORDER BY total_borrows DESC;

SELECT
    c.id,
    c.cname,
    COUNT(brr.id) AS total_borrows
FROM Category c
LEFT JOIN Book_Category bc
    ON c.id = bc.category_id
LEFT JOIN borrowings brr
    ON bc.book_id = brr.boid
GROUP BY
    c.id,
    c.cname
ORDER BY total_borrows DESC;

-- TASK 5
SELECT
    c.cname,
    COUNT(brr.id) AS total_borrows
FROM Category c
INNER JOIN Book_Category bc
    ON c.id = bc.category_id
INNER JOIN borrowings brr
    ON bc.book_id = brr.boid
GROUP BY c.id, c.cname
ORDER BY total_borrows DESC
LIMIT 1;

SELECT
    c.cname,
    COUNT(brr.id) AS total_borrows
FROM Category c
LEFT JOIN Book_Category bc
    ON c.id = bc.category_id
LEFT JOIN borrowings brr
    ON bc.book_id = brr.boid
GROUP BY c.id, c.cname
HAVING COUNT(brr.id) < 3
ORDER BY total_borrows ASC;

-- TASK 6

SELECT
    m.id,
    m.mname,

    COUNT(DISTINCT CASE
        WHEN brr.actual_return_date IS NULL
        AND brr.return_date < NOW()
        THEN brr.id
    END) AS overdue_books,

    COALESCE(SUM(DISTINCT CASE
        WHEN f.payment_status = 'UNPAID'
        THEN f.fine_amount
    END), 0) AS unpaid_fines,

    MAX(brr.renewal_count) AS max_renewals

FROM members m

LEFT JOIN borrowings brr
    ON m.id = brr.meid

LEFT JOIN Fines f
    ON brr.id = f.borrowing_id

GROUP BY m.id, m.mname

HAVING
    overdue_books > 0
    AND unpaid_fines > 0
    AND max_renewals > 1;
    
    DELIMITER $$

-- TASK 7
CREATE TRIGGER calculate_fine
AFTER UPDATE ON borrowings
FOR EACH ROW

BEGIN

    DECLARE overdue INT;
    DECLARE fine DECIMAL(10,2);

    IF OLD.actual_return_date IS NULL
       AND NEW.actual_return_date IS NOT NULL
       AND NEW.actual_return_date > NEW.return_date
    THEN

        SET overdue = DATEDIFF(
            NEW.actual_return_date,
            NEW.return_date
        );

        SET fine = overdue * 10;

        INSERT INTO Fines
        (
            borrowing_id,
            fine_amount,
            daily_rate,
            overdue_days,
            payment_status
        )
        VALUES
        (
            NEW.id,
            fine,
            10,
            overdue,
            'UNPAID'
        );

    END IF;

END $$

DELIMITER ;

SELECT *
FROM borrowings
WHERE id = 4;

SELECT *
FROM Fines
WHERE borrowing_id = 4;

-- TASK 8
DELIMITER $$

CREATE PROCEDURE issue_book(
    IN p_member_id INT,
    IN p_book_id INT
)
BEGIN

    DECLARE v_membership_id INT;
    DECLARE v_max_books INT;
    DECLARE v_duration INT;
    DECLARE v_borrowed INT;
    DECLARE v_fines DECIMAL(10,2);
    DECLARE v_available INT;

    -- Check member and active membership
    SELECT m.membership_type_id,
           mt.max_books,
           mt.max_borrow_days
    INTO v_membership_id, v_max_books, v_duration
    FROM members m
    INNER JOIN Membership_Types mt
        ON m.membership_type_id = mt.id
    WHERE m.id = p_member_id
      AND m.is_active = 1;

    -- Check unpaid fines
    SELECT COALESCE(SUM(f.fine_amount), 0)
    INTO v_fines
    FROM Fines f
    INNER JOIN borrowings brr
        ON f.borrowing_id = brr.id
    WHERE brr.meid = p_member_id
      AND f.payment_status = 'UNPAID';

    IF v_fines > 500 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Unpaid fines exceed Rs.500';
    END IF;

-- TASK 9
    -- Check borrowing limit
    SELECT COUNT(*)
    INTO v_borrowed
    FROM borrowings
    WHERE meid = p_member_id
      AND actual_return_date IS NULL;

    IF v_borrowed >= v_max_books THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Borrowing limit exceeded';
    END IF;

    -- Check book availability
    SELECT COUNT(*)
    INTO v_available
    FROM books
    WHERE id = p_book_id
      AND copies > 0;

    IF v_available = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book not available';
    END IF;

    -- Insert borrowing record
    INSERT INTO borrowings
    (boid, brid, meid, borrow_date, return_date)
    VALUES
    (p_book_id, 1, p_member_id, NOW(),
     DATE_ADD(NOW(), INTERVAL v_duration DAY));

    SELECT 'Book issued successfully' AS message;

END $$

DELIMITER ;

DESC members;
DESC Membership_Types;

DELIMITER $$

CREATE PROCEDURE sp_return_book(IN p_borrowing_id INT)
BEGIN
    DECLARE v_book_id INT;
    DECLARE v_branch_id INT;
    DECLARE v_actual_return DATETIME;

    -- Check borrowing record
    SELECT boid, brid, actual_return_date
    INTO v_book_id, v_branch_id, v_actual_return
    FROM borrowings
    WHERE id = p_borrowing_id;

    -- Check if already returned
    IF v_actual_return IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book already returned';

    ELSE
        -- Update actual return date
        UPDATE borrowings
        SET actual_return_date = NOW()
        WHERE id = p_borrowing_id;

        -- Restore branch stock
        UPDATE book_branches
        SET copies = copies + 1
        WHERE boid = v_book_id
        AND brid = v_branch_id;

    END IF;
END $$

DELIMITER ;

CALL sp_return_book(7);

SELECT * FROM borrowings
WHERE id = 4;

SELECT * FROM Fines
WHERE borrowing_id = 4;

