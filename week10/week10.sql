use company;
#1) Shows the customer locations.

create view view_customer_locations as
select CustomerName, Country from Customers;

select * from view_customer_locations;

#2) Total quantity ordered for each product.

create view  view_product_sales as 
select  p.ProductName,
sum(od.Quantity) as TotalQuantity
from OrderDetails od
join Products p on od.ProductID = P.ProductID
group by p.ProductName;

select * from view_product_sales;

#3) Countries With the Most Customers.

create view view_customer_country_count as
select 
Country, 
count(*) as TotalCustomers 
from Customers
group by Country
order by TotalCustomers Desc;

select * from view_customer_country_count;

#4) Orders with Shipper Information.

create view view_order_shipper as 

select 
o.OrderID,
o.OrderDate,
c.CustomerName,
s.ShipperName
from Orders o 
join Customers c on o.CustomerID = c.CustomerID
join Shippers s on o.ShipperID = s.ShipperID;

select ShipperName, count(*) as OrderCount
from view_order_shipper
group by ShipperName
order by OrderCount Desc;

select* from view_order_shipper;

