 PHASE 1 -- Task 1.1 

Create DATABASE if not exists raw_products;
Use raw_products;
Drop table if exists product;
CREATE TABLE product(
id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100) not null,
sku VARCHAR(50) UNIQUE,
category VARCHAR(50),
price DECIMAL(10,2),
stock_quantity INT DEFAULT 0,
date_added DATE
);
DESC product;

<img width="1438" height="900" alt="Screenshot 2026-09-07 at 11 12 08 PM" src="https://github.com/user-attachments/assets/d1a39893-9f37-47a2-98eb-e5c3baf4d705" />

-- PHASE 2 -- Task 2.1

INSERT INTO product(product_name, sku, category, price, stock_quantity, date_added)VALUES
('Neo-Pro Laptop','LTOP-NEO-01','Electronics',1299.99, 15,'2026-01-15'),
('AeroBudsWireless', 'AU-AERO-55','Audio',89.95,120,'2026-05-20'),
('SoundWave Soundbar', 'AU-SNDW-09','Audio',199.99, 45,'2026-07-10'),
('SmartSync Watch','WEAR-SYNC-02','Wearables',249.50,0,'2026-08-01'),
('MaxCharge Powerbank',	'ACC-MAX-12','Electronics',39.99,250,'2026-09-01');
SELECT* from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/331517fb-b3fb-487d-9ad5-743ae397f7fe" />

 -- Task 2.2
SET SQL_SAFE_UPDATES = 0;
UPDATE product SET price = price * 1.05
WHERE category = 'Electronics';

 -- Task 2.3
DELETE FROM product WHERE stock_quantity = 0;
SELECT* from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/abc6ddef-e371-4af7-9e6d-dbcc306a2b14" />


-- PHASE 3 -- Task 3.1

select price from product where price between 50 and 300;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/e5a513bf-835f-4474-bc8f-8aaedbc4e431" />

select* from product where category in('Audio','Wearables');
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/82ad306c-2580-445a-bda9-2d6493854044" />

select* from product where stock_quantity>=50 order by price desc;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/8242a18e-461d-4ef9-8eae-9a0c0c889486" />

-- Task 3.2

select * from product where product_name like 'aero%';
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/bd921677-594f-4ad9-9e66-ce551679ba1a" />

select * from product where sku like '%-max-%';
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/d9a9cbd7-f4c9-4708-8fc4-9af7771aa3b6" />

select * from product where sku like '__-%';
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/74a0ecb2-a41c-4b33-84ce-ad45db5a0d5b" />


-- Task 3.3

select concat(upper(product_name), ' - (', sku, ')') as catalog_display from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/9352bdcf-df5d-47a4-a0bc-3953badd8d4a" />

select product_name, price, round(price * 0.85, 1) as discounted_price from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/e661942b-0c9e-456a-b1b6-702c71b7e8ec" />

select * from product where mod(stock_quantity, 2) = 1;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/629053ee-56b8-4003-94f5-8ac025792c76" />


-- Task 3.4
select curdate() as today, date_add(date_add(curdate(), interval 6 month), interval 2 week) as future_date;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/fc74070e-336a-4ff5-bfe0-3491b79aade0" />

select product_name, date_added,datediff(curdate(), date_added) as days_active from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/0428e902-4b11-4bdf-abdf-620eea8028d4" />

select product_name,year(date_added) as year,month(date_added) as month from product;
<img width="2880" height="1800" alt="image" src="https://github.com/user-attachments/assets/5617e0b6-a94b-4bf7-a398-959086de49d6" />


--PHASE 4

-- Scenario A
-- Query A is fast because it looks for the start of the text, allowing the system to jump straight to the correct data.
-- Query B is slow because it looks for the end of the text. The system cannot jump ahead and must scan everything line by line.

-- Scenario B
-- Hard deleting is risky because it permanently destroys records that the system still needs for background reports.
-- we use a soft delete by changing a status column to hidden. The data stays safe in the database, but regular users cannot see it anymore.
