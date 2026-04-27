CREATE DATABASE BookWorm;

USE BookWorm;

CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year INT,
    CONSTRAINT fk_author
	FOREIGN KEY (author_id) REFERENCES authors(id),
    CONSTRAINT chk_price
	CHECK (price >= 0)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality)
VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year)
VALUES
('Mắt biếc', 'Văn học', 1, 75000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 85000, 2010),
('Kính vạn hoa', 'Văn học', 1, 65000, 1995),
('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 2, 120000, 1934),
('Vụ án mạng ở nhà mục sư', 'Trinh thám', 2, 110000, 1930),
('Đắc nhân tâm', 'Kỹ năng', 3, 90000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 95000, 1948),
('Nghệ thuật nói trước công chúng', 'Kỹ năng', 3, 88000, 1915);

INSERT INTO customers (full_name, email, phone)
VALUES
('Nguyễn Văn A', 'vana@gmail.com', '0900000001'),
('Trần Thị B', 'thib@gmail.com', '0900000002'),
('Lê Văn C', 'vanc@gmail.com', '0900000003'),
('Phạm Thị D', 'thid@gmail.com', '0900000004'),
('Hoàng Văn E', 'vane@gmail.com', '0900000005');

--Test nhập trùng email
INSERT INTO customers (full_name, email, phone) 
VALUES
('Nguyễn Văn F', 'vana@gmail.com', '0900000099');

-- Lỗi sẽ xảy ra:
-- Cột email được khai báo UNIQUE nên mỗi giá trị phải là duy nhất
-- Email 'vana@gmail.com' đã tồn tại trong bảng customers
-- Khi insert trùng, MySQL sẽ báo lỗi: Duplicate entry 'vana@gmail.com' for key 'customers.email'
