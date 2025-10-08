create database apple_sales;
use apple_sales;

-- Create tables 

create table product(
product_id varchar(40),
product_name varchar(40),
category_id varchar(40),
launch_date date,
price int,
primary key(product_id)
);

INSERT INTO product (product_id, product_name, category_id, launch_date, price) VALUES
('P-1', 'MacBook', 'CAT-1', '2023-09-17', 1149),
('P-2', 'MacBook Air (M1)', 'CAT-1', '2023-11-11', 1783),
('P-3', 'MacBook Air (M2)', 'CAT-1', '2020-05-24', 1588),
('P-4', 'MacBook Pro 13-inch', 'CAT-1', '2021-01-17', 1351),
('P-5', 'MacBook Pro 14-inch', 'CAT-1', '2024-05-12', 768),
('P-6', 'MacBook Pro 16-inch', 'CAT-1', '2021-12-28', 1179),
('P-7', 'MacBook (Retina)', 'CAT-1', '2023-10-17', 231),
('P-8', 'MacBook Air (Retina)', 'CAT-1', '2020-01-16', 1847),
('P-9', 'MacBook Pro (Touch Bar)', 'CAT-1', '2024-06-17', 1304),
('P-10', 'MacBook (Early 2015)', 'CAT-1', '2022-11-19', 741),
('P-11', 'AirPods (2nd Generation)', 'CAT-2', '2022-06-13', 504),
('P-12', 'AirPods (3rd Generation)', 'CAT-2', '2021-05-30', 1842),
('P-13', 'AirPods Pro', 'CAT-2', '2024-10-06', 1167),
('P-14', 'AirPods Pro (2nd Generation)', 'CAT-2', '2021-01-29', 696),
('P-15', 'AirPods Max', 'CAT-2', '2022-08-19', 1603),
('P-16', 'Beats Studio Buds', 'CAT-2', '2024-05-07', 762),
('P-17', 'Beats Fit Pro', 'CAT-2', '2022-12-23', 1839),
('P-18', 'Beats Solo Pro', 'CAT-2', '2024-02-26', 1773),
('P-19', 'Beats Powerbeats Pro', 'CAT-2', '2020-12-15', 1060),
('P-20', 'HomePod (2nd Generation)', 'CAT-2', '2020-10-15', 689),
('P-21', 'HomePod mini', 'CAT-2', '2022-04-05', 438),
('P-22', 'iPad (10th Generation)', 'CAT-3', '2021-05-18', 1735),
('P-23', 'iPad (9th Generation)', 'CAT-3', '2022-03-08', 1949),
('P-24', 'iPad mini (6th Generation)', 'CAT-3', '2022-11-27', 573),
('P-25', 'iPad mini (5th Generation)', 'CAT-3', '2023-01-10', 1912),
('P-26', 'iPad Air (5th Generation)', 'CAT-3', '2021-03-06', 1591),
('P-27', 'iPad Air (4th Generation)', 'CAT-3', '2021-04-24', 952),
('P-28', 'iPad Pro 11-inch', 'CAT-3', '2023-05-07', 1761),
('P-29', 'iPad Pro 12.9-inch', 'CAT-3', '2023-11-10', 1167),
('P-30', 'iPad Pro (M1)', 'CAT-3', '2020-09-14', 1329),
('P-31', 'iPad Pro (M2)', 'CAT-3', '2021-08-25', 1826),
('P-32', 'iPhone 14', 'CAT-4', '2021-06-13', 1476),
('P-33', 'iPhone 14 Plus', 'CAT-4', '2023-09-04', 1259),
('P-34', 'iPhone 14 Pro', 'CAT-4', '2021-12-24', 1380),
('P-35', 'iPhone 14 Pro Max', 'CAT-4', '2024-10-07', 678),
('P-36', 'iPhone 13', 'CAT-4', '2023-06-15', 623),
('P-37', 'iPhone 13 mini', 'CAT-4', '2021-06-20', 1092),
('P-38', 'iPhone 13 Pro', 'CAT-4', '2021-03-22', 308),
('P-39', 'iPhone 13 Pro Max', 'CAT-4', '2024-05-09', 820),
('P-40', 'iPhone SE (3rd Generation)', 'CAT-4', '2022-11-10', 923),
('P-41', 'iPhone 12', 'CAT-4', '2020-03-05', 1436),
('P-42', 'iPhone 12 mini', 'CAT-4', '2020-10-31', 1607),
('P-43', 'iPhone 12 Pro', 'CAT-4', '2024-08-03', 1342),
('P-44', 'iPhone 12 Pro Max', 'CAT-4', '2020-09-09', 544),
('P-45', 'Apple Watch Series 9', 'CAT-5', '2020-09-12', 1014),
('P-46', 'Apple Watch Ultra', 'CAT-5', '2024-08-30', 346),
('P-47', 'Apple Watch SE', 'CAT-5', '2020-01-20', 1546),
('P-48', 'Apple Watch Nike Edition', 'CAT-5', '2020-06-24', 884);


----------------- Start. 

select * from category;
select * from product;
select * from sales;
select * from stores;
select * from warranty;

-- performance improvement Create Index

explain analyze
select * from sales
where store_id='ST-31'
;

ALTER TABLE sales
  MODIFY store_id VARCHAR(64);
create index sales_store_id on sales(store_id);


-- Find the number of stores in each country.

select count(Store_ID) as total_stores, Country
from stores
group by Country;

-- Calculate the total number of units sold by each store.

select * from stores;
select * from sales;

select st.Store_ID, st.Store_Name, sum(sa.quantity) from sales sa
join stores st
on sa.store_id = st.Store_ID
group by sa.store_id, st.Store_Name
;

-- Identify how many sales occurred in December 2023.
select * from sales;
describe table sales;


-- check current setting (optional)
SELECT @@SQL_SAFE_UPDATES;

-- disable for this session
SET SQL_SAFE_UPDATES = 0;
-- enable for this session
SET SQL_SAFE_UPDATES = 1;

UPDATE sales
SET sale_date = DATE_FORMAT(STR_TO_DATE(sale_date, '%d-%m-%Y'), '%Y-%m-%d')
WHERE sale_date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$';


SELECT * FROM sales WHERE NOT (sale_date REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$') LIMIT 100;

ALTER TABLE sales MODIFY COLUMN sale_date DATE;

-- Identify how many sales occurred in December 2023.
select * from sales;
select store_id, sale_date,sum(quantity) as total_sales from sales
where month(sale_date) = 12 and year(sale_date)=2023
group by store_id, sale_date;

-- Determine how many stores have never had a warranty claim filed.

select * from stores;
select * from warranty;
select * from sales;

select distinct store_id from sales;

select distinct store_id from sales sa
right join warranty wr
on sa.sale_id = wr.sale_id
where sa.store_id is null;

insert into stores
values('ST-10000','Apple new watch','New York','United States');


select * from stores
where store_id not in(
select distinct store_id from sales sa
right join warranty wr
on sa.sale_id = wr.sale_id)
;

-- Calculate the percentage of warranty claims marked as "Pending".
select distinct repair_status from warranty;
select * from warranty;

select count(claim_id) from warranty
where repair_status = 'Pending';

select count(claim_id) from warranty;

select
(select count(claim_id) from warranty
where repair_status = 'Pending')/count(claim_id) * 100 as percentage_of_Pending
from warranty;


-- Identify which store had the highest total units sold in the last year.

select * from sales;
select * from stores;

select st.Store_ID, sum(sa.quantity) as total, MAX(st.store_name) from stores as st
join sales sa
on st.Store_ID = sa.store_id
where month(sa.sale_date)=9 and year(sa.sale_date)=2023
group by st.store_id
order by total desc
 ;

select sa.Store_ID, sum(sa.quantity) as total from sales as sa
where month(sa.sale_date)=9 and year(sa.sale_date)=2023
group by sa.store_id
order by total desc
 ;
 
select st.Store_ID, sum(sa.quantity) as total, st.store_name from stores as st
join sales sa
on st.Store_ID = sa.store_id
where month(sa.sale_date)=9 and year(sa.sale_date)=2023
group by st.store_id, st.store_name
order by total desc
 ;

-- Count the number of unique products sold in the last year.

select * from sales;
select * from product;

select * from product
where product_id in(
select distinct product_id from sales
where year(sale_date)= 2023);


-- Find the average price of products in each category.
select * from category;
select * from product;

select avg(p.price) average_price, p.category_id, c.category_name from product p
join category c
on p.category_id = c.category_id
group by p.category_id,c.category_name;

select avg(p.price) average_price, p.category_id from product p
group by p.category_id;

-- How many warranty claims were filed in 2020?


select * from warranty;

select count(claim_id) from warranty
where year(claim_date)= 2024;

-- For each store, identify the best-selling day based on highest quantity sold.

select * from sales;
select * from stores;


select sum(quantity) as total, day(sale_date), store_id,
rank() over(partition by store_id order by sum(quantity) desc) 
from sales
group by day(sale_date) , store_id 
order by 3,total desc;



-- Identify the least selling product in each country for each year based on total units sold.
select * from category;
select * from product;
select * from sales;
select * from stores;
select * from warranty;
   
select * from
(
select sum(s.quantity) as total, p.product_name,  st.Country,
rank() over(partition by st.Country order by sum(s.quantity) asc) as ranked
from sales s
join stores st
on s.store_id= st.store_id
join product p
on s.product_id = p.product_id
group by  st.Country, p.product_name
) as new
where ranked = 1
;

-- or

with rank_product
as
(
select sum(s.quantity) as total, p.product_name,  st.Country,
rank() over(partition by st.Country order by sum(s.quantity) asc) as ranked
from sales s
join stores st
on s.store_id= st.store_id
join product p
on s.product_id = p.product_id
group by  st.Country, p.product_name
) 
select * from rank_product
where ranked = 1
;
   
   
-- Calculate how many warranty claims were filed within 180 days of a product sale.
   

SELECT DATEDIFF('2023-10-10', '2023-10-01') AS days_diff;

select *,datediff(wr.claim_date,sa.sale_date) as days_diff from sales sa
join warranty wr
on sa.sale_id = wr.sale_id
where datediff(wr.claim_date,sa.sale_date)<=180
;
  
select count(sale_id) from (
select sa.sale_date, sa.store_id, sa.product_id, sa.quantity, 
wr.claim_id, wr.claim_date, wr.sale_id, wr.repair_status,
datediff(wr.claim_date,sa.sale_date) as days_diff from sales sa
join warranty wr
on sa.sale_id = wr.sale_id
where datediff(wr.claim_date,sa.sale_date)<=180) as x
;




-- List the months in the last three years where sales exceeded 7,000 units in the USA.

select * from product;
select * from sales;
select * from stores;
select * from warranty;

select sum(sa.quantity) as total, DATE_FORMAT(sale_date, '%Y-%m') AS month_year 
from sales sa
join stores st
on sa.store_id = st.store_id
where st.country = 'United States' and sa.sale_date >= DATE_SUB(CURDATE(), INTERVAL 3 year)
group by DATE_FORMAT(sale_date, '%Y-%m')
having sum(sa.quantity)>7000 
;


-- Identify the product category with the most warranty claims filed in the last two years.
select * from product;
select * from sales;
select * from warranty;

select count(wr.claim_id), p.category_id from warranty wr
left join sales sa
on wr.sale_id = sa.sale_id
join product p
on sa.product_id = p.product_id
where wr.claim_date >= DATE_SUB(CURDATE(), INTERVAL 2 year)
group by p.category_id
;


