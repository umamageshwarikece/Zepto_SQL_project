create table zepto (
sku_id serial primary key,
category varchar,
name varchar not null,
mrp numeric(8,2),
discountPercent numeric,
availableQuantity int,
discountedSellingPrice numeric(8,2),
weightInGms int,
outOfStock boolean,
quantity int)

---data expolaration
select count(*) from zepto

---sample data
select * from zepto

---null values
select * from zepto
where category is null
or
name is null
or
mrp is null
or
discountpercent is null
or
availablequantity is null
or
discountedsellingprice is null
or
weightingms is null
or
outofstock is null
or
quantity is null

---different products in category
select distinct category from zepto
order by category

---products in stock vs out of stock
select outofstock, count(sku_id)
from zepto
group by outofstock

---product name present multiple times
select name, count(sku_id) as "Number of SKUs"
from zepto
group by name
having count(sku_id) >1
order by count(sku_id) desc

---products with price = 0
select * from zepto 
where mrp = 0 or discountedsellingprice = 0

delete from zepto where mrp = 0

---covert paise to rupees
update zepto
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0

select mrp , discountedsellingprice from zepto

---1. Find the top 10 best-value products based on the discount percentage.
select distinct name, mrp,discountpercent 
from zepto
order by discountpercent desc
limit 10;

---2. What are the products with high MRP but out of stock?
select distinct name, mrp
from zepto
where outofstock = TRUE and mrp > 300
order by mrp desc;

---3. Calculate estimated revenue for each category.
select category,
sum (discountedsellingprice * availablequantity) as total_revenue
from zepto
group by category
order by total_revenue;

---4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
select distinct name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10
order by mrp desc, discountpercent desc;

---5. Identify the top 5 categories offering the highest average discount percentage.
select category, 
round(avg(discountpercent),2) as avg_discountpercent
from zepto
group by category 
order by avg_discountpercent desc
limit 5;

---6. Find the price per gram for products above 100g and sort by best value.
select distinct name, weightingms, discountedsellingprice,
round(discountedsellingprice/weightingms,2) as price_per_gms
from zepto
where weightingms >= 100
order by price_per_gms 

---7. Group the products into categories like Low, Medium, Bulk.
select distinct name, weightingms,
case when weightingms < 1000 then 'Low'
	when weightingms < 5000 then 'Medium'
	else 'Bulk'
	end as weight_Category
from zepto;

---8. What is the total inventory weight per category?
select category,
sum(weightingms* availablequantity) as total_weight
from zepto
group by category
order by total_weight;
