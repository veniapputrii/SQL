--1.
select i.invoice_num, i.invoice_date, c.cust_id, c.first_name, c.last_name from invoices i 
inner join customer c on i.cust_id = c.cust_id;

--2. 
select i.invoice_num, i.cust_id, c.first_name, c.last_name from invoices i 
inner join customer c on i.cust_id = i.cust_id
where invoice_date = '15/11/21';

--3.
select il.invoice_num, i.invoice_date, il.item_id, il.quantity, il.quoted_price from invoice_line il
inner join invoices i on i.invoice_num = il.invoice_num;

--4.
select c.cust_id, c.first_name, c.last_name from customer c
inner join invoices i on i.cust_id = c.cust_id
where i.invoice_date IN ('15/11/21');

--5.
select c.cust_id, c.first_name, c.last_name from customer c
where exists(
select invoice_date  
from invoices
where invoice_date ='15/11/21');

--6.
select c.cust_id, c.first_name, c.last_name from customer c 
inner join invoices i on i.cust_id = c.cust_id 
where i.invoice_date != '15/11/21';

--7.
select i.invoice_num, i.invoice_date, il.item_id, it.description, it.category from item it
inner join invoice_line il on il.item_id = it.item_id
inner join invoices i on i.invoice_num = il.invoice_num;

--8.
select i.invoice_num, i.invoice_date, il.item_id, it.description, it.category from item it
inner join invoice_line il on il.item_id = it.item_id
inner join invoices i on i.invoice_num = il.invoice_num
order by it.category, i.invoice_num;

--9.
-- rep_id is sales_rep primary key, it cannot be multiple times
select sr.rep_id, sr.first_name, sr.last_name from sales_rep sr 
where sr.rep_id IN (
		select distinct rep_id
		from customer 
		where credit_limit = 500)
order by sr.rep_id asc;

--10.
select distinct sr.rep_id, sr.first_name, sr.last_name from sales_rep sr 
inner join customer c on c.rep_id = sr.rep_id 
where c.credit_limit = 500
order by sr.rep_id desc;

--11.
select c.cust_id, c.first_name, c.last_name from customer c 
	inner join invoices i on i.cust_id = c.cust_id 
	inner join invoice_line il on il.invoice_num  = i.invoice_num 
	inner join item it on it.item_id = il.item_id 
where it.description= 'Wild Bird Food (25 lb)';

--12.
select i.item_id, i.description, i.category, i2.item_id,i2.description, i2.category  from item i
inner join item i2 on i.category = i2.category
and i.item_id != i2.item_id ;


--13.
select i.invoice_num, i.invoice_date from invoices i
inner join customer c on c.cust_id = i.cust_id 
where c.first_name = 'James' 
and c.last_name = 'Gonzalez';

--14.
select i.invoice_num, i.invoice_date from invoices i 
inner join invoice_line il on il.invoice_num = i.invoice_num 
inner join item it on it.item_id = il.item_id 
where it.description = 'Wild Bird Food (25 lb)';

--15.
select i.invoice_num, i.invoice_date from invoices i 
inner join customer c on c.cust_id = i.cust_id
inner join invoice_line il on il.invoice_num = i.invoice_num 
inner join item it on it.item_id = il.item_id 
where (c.first_name = 'James' 
and c.last_name = 'Gonzalez')
or it.description = 'Wild Bird Food (25 lb)';


--16.
select i.invoice_num, i.invoice_date from invoices i 
inner join customer c on c.cust_id = i.cust_id
inner join invoice_line il on il.invoice_num = i.invoice_num 
inner join item it on it.item_id = il.item_id 
where c.first_name = 'James' 
and c.last_name = 'Gonzalez'
and it.description = 'Wild Bird Food (25 lb)';

--17.
select i.invoice_num, i.invoice_date from invoices i 
inner join customer c on c.cust_id = i.cust_id
inner join invoice_line il on il.invoice_num = i.invoice_num 
inner join item it on it.item_id = il.item_id 
where c.first_name = 'James' 
and c.last_name = 'Gonzalez'
and it.description != 'Wild Bird Food (25 lb)';

--18.
select item_id, description, price, category 
from item
where price  >  
	(	select max(price)
		from item 
		where category = 'CAT');

--19.
select it.item_id, it.description, it.on_hand, il.invoice_num, il.quantity
from item it
left join invoice_line il on il.item_id = it.item_id;

--20.
select item_id, description, price, category 
from item
where price  >  
	any(select price
		from item 
		where category = 'CAT');


--21.
select c.cust_id, c.first_name, c.last_name, sr.first_name, sr.last_name from customer c 
right join sales_rep sr on c.rep_id = sr.rep_id
order by sr.rep_id;

