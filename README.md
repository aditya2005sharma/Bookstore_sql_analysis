# Bookstore Sales Analysis (SQL / PostgreSQL)

## Business problem
A small online bookstore wants to know what sells, who buys, and what to restock, so it can protect revenue and avoid running out of its best-selling books.

## About this project
I built the base database and first queries while following a guided SQL tutorial, then extended the analysis with my own questions.

## Tables
![Table diagram](ERD.PNG.png)

| Table | Purpose |
|---|---|
| Books | Catalogue: title, author, genre, price, stock |
| Customers | Customer details: name, city, country |
| Orders | Sales: customer, book, date, quantity, total amount |

One customer can place many orders, and one book can appear in many orders.

## Questions answered
- Which genre earns the most revenue?
- What is the revenue each month?
- Which books were never ordered?
- Who are the top-spending and repeat customers?
- Which books are running low on stock?

## Key findings
- **Revenue:** Romance was the top genre with 17% of the $75,628 total revenue.
- **Customers:** 139 customers placed 2 or more orders; the top customer spent $1,398.
- **Stock:** 10 books have fewer than 2 copies left after orders.

## Recommendations
1. Keep Romance titles, the top genre at 17% of revenue, well stocked.
2. Reorder the 10 books with fewer than 2 copies left first.
3. Reward or re-engage the 139 repeat customers with offers, since they already buy repeatedly.
   
## Skills used
SQL (PostgreSQL), joins, subqueries, GROUP BY / HAVING, CASE, CTEs, window functions.

## How to run
1. Create a database in PostgreSQL, for example `bookstore`.
2. Run `schema.sql` to create the tables.
3. Load the data:
   `\copy Books FROM 'data/Books.csv' CSV HEADER;`
   `\copy Customers FROM 'data/Customers.csv' CSV HEADER;`
   `\copy Orders FROM 'data/Orders.csv' CSV HEADER;`
4. Run `queries.sql`.

## Author
Aditya Sharma | linkedin.com/in/aditya-sharma
