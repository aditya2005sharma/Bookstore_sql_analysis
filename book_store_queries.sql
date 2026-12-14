
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- QUERIES

-- 1) Retrieve all books in the "Fiction" genre:
select book_id, title, genre from Books where genre='Fiction';


-- 2) Find books published after the year 1950:

select * from books where published_year > '1950';

-- 3) List all customers from the Canada:

select * from customers where country='Canada';


-- 4) Show orders placed in November 2023:

select * from orders where order_date between '2023-11-01' and '2023-11-30';
--or 
select * from orders where extract(Year from order_date)='2023' and extract(month from order_date)='11';


-- 5) Retrieve the total stock of books available:
select sum(stock) as total_stock from books;

-- 6) Find the details of the most expensive book:

select * from books order by price desc limit 1;
--or
select * from books where price= (select max(price) from books);


-- 7) Show all customers who ordered more than 1 quantity of a book:
select * from orders where quantity>1;


-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders where total_amount > 20;

-- 9) List all genres available in the Books table:
select distinct genre from books;


-- 10) Find the book with the lowest stock:
select * from books where stock=( select min(stock) from books)
;
-- or
select * from books order by stock asc;

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) from orders;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
select b.genre, sum(o.quantity) from Books b inner join orders o on b.book_id=o.book_id group by b.genre;




-- 2) Find the average price of books in the "Fantasy" genre:
select genre, avg(price) from books where genre='Fantasy' group by genre;


-- 3) List customers who have placed at least 2 orders:
select orders.customer_id, count(orders.order_id), customers.name from orders join customers on customers.customer_id= orders.customer_id
group by orders.customer_id, customers.name having count(orders.order_id)>=2 order by orders.customer_id;


-- 4) Find the most frequently ordered book:
select b.title,o.book_id, count(o.order_id) as order_count from orders o join books b on b.book_id=o.book_id
group by o.book_id, b.title order by count(o.order_id) desc limit 1; 




-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from books where genre='Fantasy' order by price desc limit 3;



-- 6) Retrieve the total quantity of books sold by each author:

select b.author, sum(o.quantity) from orders o join books b on o.book_id=b.book_id group by b.author ;
select distinct count(author) from books;


-- 7) List the cities where customers who spent over $30 are located:

select Distinct c.city, o.total_amount
from orders o 
join customers c on o.customer_id=c.customer_id 
where o.total_amount>30 ;

-- 8) Find the customer who spent the most on orders:

select o.customer_id, c.name, sum(o.total_amount)
from orders o join customers c on o.customer_id=c.customer_id
group by c.name, o.customer_id
order by sum(o.total_amount) desc
limit 1;


--9) Calculate the stock remaining after fulfilling all orders:

select b.book_id, b.title, b.stock, coalesce(sum(o.quantity),0) as order_quantity, b.stock-coalesce(sum(o.quantity),0) as remaining_stock
from books b left join orders o on b.book_id=o.book_id
group by b.book_id order by b.book_id; 

select sum(total_amount) from orders where book_id= 184;

--10) Which genre earns the most revenue?

select b.genre, sum(o.total_amount) as revenue, count(o.order_id) as orders from orders o join books b on b.book_id=o.book_id
group by b.genre order by revenue desc;

--11) Revenue for each month?

Select date_trunc('month', order_date):: date  as order_month, Sum(total_amount) as revenue,
count(*) as orders
from orders group by order_month
order by order_month;

-- 12) Average Order value in each country?

Select c.country, round(avg(o.total_amount), 2) as avg_order_value,
count(o.order_id) as Orders
from orders o
join customers c on o.customer_id=c.customer_id
group by c.country
order by avg_order_value desc;

-- 13)Which books have never been ordered?

Select b.book_id, b.title from books b 
left join orders o on b.book_id=o.book_id
where o.order_id is null;

-- 14)How do sales compare across price bands?

SELECT CASE
           WHEN b.price < 10  THEN 'Under 10'
           WHEN b.price <= 20 THEN '10 to 20'
           ELSE 'Over 20'
       END AS price_band,
	   sum(o.quantity) as units_sold,
	   sum(o.total_amount) as revenue
from books b join orders o
on b.book_id=o.book_id
group by price_band
order by revenue;

-- 20)Which books cost more than the average books price?

select title, author, genre, price from books 
where price>(select avg(price) from books)
order by price desc;

















