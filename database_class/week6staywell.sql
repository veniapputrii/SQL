--1.
select p.office_num, p.address, p.monthly_rent, o.owner_num, o.first_name, o.last_name
from PROPERTY p 
inner join owner o on o.owner_num = p.owner_num;

--2.
select property_id, description, status from service_request
where status in ('Open', 'Completed');

--3.
select property_id, office_num, address, est_hours, spent_hours, owner_num, last_name
from SERVICE_REQUEST sr 
inner join OWNER o on o.

--4. 
select o.first_name, o.last_name from OWNER o 
inner join property p on p.OWNER_NUM = o.OWNER_NUM 
Where p.BDRMS in (2);

--5.
select first_name, last_name from OWNER
where exists(
	select bdrms
	from property
	where bdrms = 2);

--6.
select p.property_id, p.bdrms, p2.PROPERTY_ID, p2.BDRMS  from PROPERTY p 
inner join PROPERTY p2 on p2.bdrms  = p.bdrms
and p.property_id != p2.property_id
order by p.property_id, p2.property_id asc;

--7.
select p.sqr_ft, p.owner_num, o.last_name, o.first_name from property p
inner join owner o on o.owner_num = p.OWNER_NUM 
inner join OFFICE o2 on o2.OFFICE_NUM = p.OFFICE_NUM 
where o2.office_name = 'StayWell-Colombia City';

--8.
select p.sqr_ft, p.owner_num, o.last_name, o.first_name from property p
inner join owner o on o.owner_num = p.OWNER_NUM 
inner join OFFICE o2 on o2.OFFICE_NUM = p.OFFICE_NUM 
where o2.office_name = 'StayWell-Colombia City'
and p.bdrms = 3;

--9.
select p.office_num, p.address, p.monthly_rent from PROPERTY p 
inner join OWNER o on o.owner_num = p.OWNER_NUM 
where o.state = 'WA';

--10.
select p.office_num, p.address, p.monthly_rent from PROPERTY p 
inner join OWNER o on o.owner_num = p.OWNER_NUM 
where o.state = 'WA'
and bdrms = 2;

--11.
select p.office_num, p.address, p.monthly_rent from PROPERTY p 
inner join OWNER o on o.owner_num = p.OWNER_NUM 
where o.state = 'WA'
and p.bdrms != 2;

--12.
select service_id, property_id from SERVICE_REQUEST sr 
where est_hours > (select 
			est_hours 
			from SERVICE_REQUEST
			where category_number = 5
			)
order by EST_HOURS desc
limit 1;

--13.
select service_id, property_id from SERVICE_REQUEST sr 
where est_hours > (select 
			est_hours 
			from SERVICE_REQUEST
			where category_number = 5);

--14.
select p.address,p.sqr_ft, p.owner_num, sr.service_id, sr.est_hours, sr.spent_hours
from SERVICE_REQUEST sr
inner join PROPERTY p on p.PROPERTY_ID = sr.PROPERTY_ID
where sr.CATEGORY_NUMBER = 4;

--15.
