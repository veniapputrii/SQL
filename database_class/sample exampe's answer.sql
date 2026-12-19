--Easy
--1
select * spot
where spot_type = 'Power Hookup';


--2
select * from diner
order by diner_last_name, diner_first_name;

--3
select COUNT(*) FROM orders;

--4
select round(AVG(tms.listed_price), 2) as avg_listed_price from truck_menu_stock tms;

--5
select mi.item_name, mi.item_qty_type from menu_item mi 
where mi.item_size = 'large';

--6
select rdi.rally_date, rdi.rally_max_temp from rally_date_info rdi 
where rally_rain_flag = 1
order by rally_max_temp DESC;

--7
select rdi.rally_day, COUNT(*) from rally_date_info rdi 
where rally_day = 'Friday'
or rally_day = 'Sunday'
group by rally_day;

--8
select * from diner d 
where d.diner_zip in ('1051', '1111');

--9
select * from menu_item mi 
where item_name like '%Chimney%'
or item_name like '%Fries';

--10
select * from truck_menu_stock tms 
WHERE listed_price BETWEEN 8 and 11
and quantity > 40;

--Intermediate
--11.
select rally_date, special_notes from rally_date_info
where special_notes is not null;

--12.
select truck_name, concat(owner_first_name ,' ', owner_last_name ) as full_name 
from  truck;

--13.
select truck_name, sum(o.quantity) as total_quantity from truck i
inner join orders o on o.truck_id = i.truck_id 
group by i.truck_name 
order by total_quantity desc;

--14.
select rally_date, sum(o.quantity * o.price_per_qty ) as revenue from orders o 
group by rally_date 
order by revenue desc
limit 5;

--15.
select mc.category_name, count(o.item_id) as total_item_order from menu_category mc 
inner join menu_item mi on mi.category_id = mc.category_id 
inner join orders o on o.item_id =  mi.item_id
group by mc.category_name ;


--16.
select rdi.rally_day, avg(o.quantity) as avg_quantity from rally_date_info rdi 
inner join orders o on o.rally_date = rdi.rally_date 
where rdi.rally_day in ('Friday','Sunday')
group by rdi.rally_day ;


--17.
select * from diner d 
inner join zip_data zd on zd.zip_code = d.diner_zip 
where zd.median_household_income_eur > 10000;


--18.
select t.truck_id, count(tsa.spot_number ) as total from truck t 
inner join truck_spot_assignments tsa on tsa.truck_id = t.truck_id 
inner join spot s on s.spot_number  = tsa.spot_number 
where s.spot_zone = 'C'
group by t.truck_id
having total >= 85 ;

select tsa.truck_id, count(*) as total from truck_spot_assignments tsa 
inner join spot s on s.spot_number  = tsa.spot_number 
where s.spot_zone = 'C'
group by tsa.truck_id 
having total > 85;


--19.
select tms.truck_id, sum((tms.listed_price - o.price_per_qty)*o.quantity) as dicount
from truck_menu_stock tms 
inner join orders o on tms.item_id = o.item_id 
inner join truck t on o.truck_id = t.



--20.
select mi.item_name, COUNT(distinct tms.truck_id ) as number_of_trucks  
from menu_item mi 
inner join truck_menu_stock tms on tms.item_id = mi.item_id
group by mi.item_id,item_name
having number_of_trucks > 1;


--Advanced
--21
select *
from rally_date_info rdi 
inner join truck_spot_assignments tsa  on rdi.rally_date = tsa.rally_date
where tsa.truck_id  = (
			select t.truck_id from truck t 
			where t.cuisine_type != 'Sweet Treats');

--22.
select d.* from diner d
where d.diner_id = (
					select o.item_id from orders o
					inner join menu_item mi on mi.item_id = o.item_id 
					where mi.item_id != 'Elote Cup'
					and o.rally_date = (
					select rdi.rally_date from rally_date_info rdi 
					where rdi.rally_snow_flag = 1));



--23.
select 
