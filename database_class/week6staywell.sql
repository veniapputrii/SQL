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
select first_name, last_name 

