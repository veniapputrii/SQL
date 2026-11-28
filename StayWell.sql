--1. Create the large_property table
CREATE TABLE large_property (
office_num decimal(2,0),
address char(25),
bdrms decimal(2,0),
floors decimal(2,0),
monthly_rent decimal(6,2),
owner_num char(5)
)
CREATE view dogs as 
select item_id, description, on_hand, price from Item where category = 'DOG';

select * from dogs where (price > 50);

create view veni as 
select item_id, description, location, price from Item;

create view rep_cust(RID, RLAST, CID, CFIRST, CLAST)as
select sales_rep.Rep_id, sales_rep.first_name, sales_rep.last_name, customer.first_name, customer.last_name
from sales_rep, customer
where (sales_rep.rep_id = customer.rep_id)
order by sales_rep.rep_id, cust_id

create view cred_cust (credit_limit, num_customers) as
select credit_limit, count(*)
from customer group by credit_limit order by credit_limit;

create index rep_name on sales_rep(last_name, first_name);
create index balind on customer (balance);

create view major_customer as
select cust_id, first_name,last_name, credit_limit, rep_id
from customer where credit_limit > 500;


UPDATE invoice_line
SET quoted_price = REPLACE(quoted_price, ',', '.');

CREATE VIEW ITEM_INVOICE AS
SELECT Item.Item_ID, Item.Description, Item.Price, invoices.Invoice_Num, invoices.Invoice_Date, Invoice_Line.Quantity, Invoice_Line.Quoted_Price
FROM ITEM, INVOICE_LINE, INVOICES
   WHERE ITEM.ITEM_ID = INVOICE_LINE.ITEM_ID
   AND INVOICE_LINE.INVOICE_NUM = INVOICES.INVOICE_NUM;

drop view item_invoice;

select item_id, description, invoice_num, quoted_price from item_invoice where quoted_price > 100.00; 

select item.item_id, item.description, item.price, invoices.invoice_num, invoices.invoice_date, invoice_line.quantity, invoice_line.invoice_num, 
invoice_line.quoted_price from item, invoices, invoice_line where quoted_price > 100;

CREATE VIEW INVOICETOTAL AS SELECT INVOICES.INVOICE_NUM, SUM(QUANTITY*QUOTED_PRICE) AS TOTAL FROM INVOICES, INVOICE_LINE WHERE INVOICES.INVOICE_NUM = INVOICE_LINE.INVOICE_NUM GROUP BY INVOICES.INVOICE_NUM;
 

create view invoice_total as
select invoice_num, sum(quantity * quoted_price) as total_amount
from invoice_line
inner join  invoices
group by invoice_num
order by invoice_num;

select * from invoice_total where total_amount > 250;

select invoice_num, (quantity * quoted_price) as total_amount
from invoice_line
group by invoice_num
having total_amount > 250
order by invoice_num
;

select * from sqlite_schema
where type = 'table';


create index rep_name on sales_rep(last_name, first_name);
create index balind on customer (balance);

create index item_index1 on invoice_line(item_id);
create index item_index2 on item(category);
create index item_index3 on item(category, location);
create index item_index4 on item(category desc, location);

