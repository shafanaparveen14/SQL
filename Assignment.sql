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

INSERT INTO product(product_name, sku, category, price, stock_quantity, date_added)VALUES
('Neo-Pro Laptop','LTOP-NEO-01','Electronics',1299.99, 15,'2026-01-15'),
('AeroBudsWireless', 'AU-AERO-55','Audio',89.95,120,'2026-05-20'),
('SoundWave Soundbar', 'AU-SNDW-09','Audio',199.99, 45,'2026-07-10'),
('SmartSync Watch','WEAR-SYNC-02','Wearables',249.50,0,'2026-08-01'),
('MaxCharge Powerbank',	'ACC-MAX-12','Electronics',39.99,250,'2026-09-01');
SELECT* from product;

SET SQL_SAFE_UPDATES = 0;
UPDATE product SET price = price * 1.05
WHERE category = 'Electronics';


DELETE FROM product WHERE stock_quantity = 0;
SELECT* from product;

select price from product where price between 50 and 300;
select* from product where category in('Audio','Wearables');
select* from product where stock_quantity>=50 order by price desc;
select * from product where product_name like 'aero%';
select * from product where sku like '%-max-%';
select * from product where sku like '__-%';

select concat(upper(product_name), ' - (', sku, ')') as catalog_display from product;
select product_name, price, round(price * 0.85, 1) as discounted_price from product;
select * from product where mod(stock_quantity, 2) = 1;

select curdate() as today, date_add(date_add(curdate(), interval 6 month), interval 2 week) as future_date;
select product_name, date_added,datediff(curdate(), date_added) as days_active from product;
select product_name,year(date_added) as year,month(date_added) as month from product;

-- Scenario A
-- Query A is fast because it looks for the start of the text, allowing the system to jump straight to the correct data.
-- Query B is slow because it looks for the end of the text. The system cannot jump ahead and must scan everything line by line.

-- Scenario B
-- Hard deleting is risky because it permanently destroys records that the system still needs for background reports.
-- we use a soft delete by changing a status column to hidden. The data stays safe in the database, but regular users cannot see it anymore.