use Zepto_SQL_Project

--data exploration

---count of row 

select count(*) from Zepto

---sample data 

select top 10 * from Zepto

---- Null Values 

select * From Zepto
where name is null
or
Category is null
or
name is null
or
mrp is null
or
discountPercent is null
or
availableQuatity is null
or
discountSellingPrice is null
or
weightInGms is null
or
OutOfStock is null
or
Quatity is null;

---different product categories
select distinct Category
from Zepto
order by Category

----product in stock vs out of stock

select OutOfStock, count(Sku_id)
from Zepto
group by OutOfStock;

---product names present multiple times 
select name, count(Sku_id) as "Number of SKUs"
from Zepto
group by name
having count(Sku_id)>1
order by count (Sku_id) desc;

--- data cleaning 

--- products with price = 0

select * from Zepto
where mrp = 0 or discountSellingPrice = 0;

delete from Zepto where mrp = 0

--- convert paise to rupees 
update Zepto
set mrp = mrp/100.0,
discountSellingPrice = discountSellingPrice/100.0;

select mrp,discountSellingPrice from Zepto

---Q1. Find the top 10 best-value products based on the dicount percentage.

select Distinct top 10 name, mrp,discountPercent
from Zepto
order by discountPercent desc;

---Q2.What are the product with high mrp but out of stock 

select distinct name, mrp
 from Zepto
 where OutOfStock = 1 and mrp >300
 order by mrp desc;

---Q3. Calculate Estimated Revenue for each category

select Category,
sum(discountSellingPrice * availableQuatity) as Total_revenue
from Zepto
group by Category
order by Total_revenue

---Q4. Find all product where mrp is greater than rs.500 and discount is less than 10%.

select distinct name, mrp,discountPercent
from Zepto
where mrp>500 and discountPercent< 10
order by mrp desc, discountPercent desc;

--Q5. Identify the top 5 categories offering the highest average dicount percentage.

SELECT TOP 5 
    Category,
    ROUND(AVG(discountPercent), 2) AS avg_discount
FROM Zepto
GROUP BY Category
ORDER BY avg_discount DESC;

---Q6. Find the price Per gram for products above 100g and sort by  best value.

select distinct name, weightInGms,discountSellingPrice,
round(discountSellingPrice/weightInGms,2) as price_per_gram
from Zepto
where weightInGms >=100
order by price_per_gram;

---Q7. Group the product into categories like low, medium, bulk.

select distinct name, weightInGms,
case when weightinGms < 1000 then 'Low'
     when weightInGms <5000  then ' Medium'
	 else 'Bulk'
	 End as weightInGms_category
from Zepto

---Q8. What is the Total Inventory Weight Per category.

select Category,
sum (weightInGms * availableQuatity) as Total_weight
from Zepto
group by Category
order by Total_weight





