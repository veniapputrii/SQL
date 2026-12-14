--1. 
select item_id, description, price from item;

--2.
select * from invoices;

--3.
select first_name, last_name from customer
where credit_limit >=1000;

--4.
select * from invoices
where cust_id = '125' 
and invoice_date = '15/11/21';

--5.
select cust_id, first_name, last_name, rep_id from customer
where rep_id = 10 or rep_id = 15;

--6.
select item_id, description from item
where category != 'HOR';

--7.
select item_id, description, on_hand from item
where on_hand >=10 and on_hand <= 30;

select item_id, description, on_hand from item
where on_hand between 10 and 30;

--8.
select item_id, description, (on_hand*price) as on_hand_value from item 
where category = 'CAT';

--9.
select item_id, description, (on_hand*price) as on_hand_value from item
group by item_id
having on_hand_value >= 1500;

--10.
select item_id, description from item
where category in ('FSH', 'BRD');

--11.
select cust_id, first_name, last_name from customer
where first_name like 'S%';

--12.
select * from item
order by description ;

--13.
select * from item
order by location,item_id;

--14.
select * from customer
where balance > credit_limit ;

--15.
select sum(balance) as total_balance from customer 
where rep_id = 15
and balance < credit_limit;


--16.
select item_id, description, on_hand from item
where on_hand > (select avg(on_hand) from item);

--17.
select price from item
order by price 
limit 1;

--18.
select item_id, description, price from item
where item_id  = (select item_id  from item order by price limit 1);

--19.
select rep_id,sum(balance) from customer
group by rep_id
order by rep_id desc;

--20.
select rep_id, sum(balance) as total_balance from customer
group by rep_id
having total_balance > 150
order by rep_id;

--21.
select item_id from item
where description is null;

--22.
select item_id, description from item
where category in ('DOG', 'CAT') and description like '%Small%';

--23. 
select item_id, description, (price*0.90) as discounted_price from item;





