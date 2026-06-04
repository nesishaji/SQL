create database BookRentalDB;
USE BookRentalDB;

create table Members(
member_id int auto_increment primary key, 
name varchar(100) not null, 
age int check(age>0), 
email varchar(50) unique not null, 
membership_type enum ('basic','premium','gold')not null);

INSERT INTO Members (name, age, email, membership_type) VALUES
('Alice Johnson', 25, 'alice@example.com', 'Premium'),
('Bob Smith', 30, 'bob@example.com', 'Basic'),
('Charlie Brown', 22, 'charlie@example.com', 'Gold'),
('David Lee', 28, 'david@example.com', 'Basic'),
('Emma Watson', 35, 'emma@example.com', 'Premium');


CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    publication_year SMALLINT NOT NULL,
    stock_count INT CHECK (stock_count >= 0)
);



INSERT INTO Books (title, author, genre, publication_year, stock_count) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 1925, 5),
('1984', 'George Orwell', 'Dystopian', 1949, 3),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960, 4),
('Moby Dick', 'Herman Melville', 'Adventure', 1851, 2),
('Pride and Prejudice', 'Jane Austen', 'Romance', 1813, 6);




CREATE TABLE Rentals (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    rental_date DATE NOT NULL,
    return_date DATE,
    rental_status ENUM('Rented', 'Returned') DEFAULT 'Rented',
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Rentals (member_id, book_id, rental_date, return_date, rental_status) VALUES
(1, 2, '2025-02-10', '2025-02-17', 'Returned'),
(2, 3, '2025-02-12', NULL, 'Rented'),
(3, 1, '2025-02-14', '2025-02-20', 'Returned'),
(4, 4, '2025-02-15', NULL, 'Rented'),
(5, 5, '2025-02-16', '2025-02-19', 'Returned'),
(1, 3, '2025-02-18', NULL, 'Rented'),
(2, 5, '2025-02-19', NULL, 'Rented'),
(3, 2, '2025-02-20', NULL, 'Rented'),
(4, 1, '2025-02-21', NULL, 'Rented'),
(5, 4, '2025-02-22', NULL, 'Rented');




CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status ENUM('Paid', 'Pending') DEFAULT 'Pending',
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Payments (member_id, amount, payment_date, payment_status) VALUES
(1, 500, '2025-02-10', 'Paid'),
(2, 300, '2025-02-12', 'Pending'),
(3, 400, '2025-02-14', 'Paid'),
(4, 250, '2025-02-15', 'Pending'),
(5, 600, '2025-02-16', 'Paid');


select genre, sum(stock_count) as total_books from Books group by genre;

select membership_type, avg(age) as avg_age_ofmembers from Members group by membership_type;


-- Function(UDF)
delimiter //
create function fine_amount(return_date date, rental_date date)
returns decimal(10,2)
deterministic
begin
	declare days_late int;
    
    if return_date is null then return 0;
    end if;
    
    if return_date < rental_date then return 0;
    end if;
    
    set days_late = datediff(return_date,rental_date)-7;
    
    if days_late <=0 then 
		return 0;
	else
		return days_late * 5;
	end if;
  end//
delimiter ;
    
    
select rental_id, member_id, book_id, rental_date, return_date,fine_amount(return_date, rental_date) as fine_amount from Rentals;
	

UPDATE Rentals SET return_date = '2025-02-25'
WHERE rental_id = 2; 
