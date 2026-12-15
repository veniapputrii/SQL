--1. 
select owner_num, last_name, first_name from owner;


--2. 
select * from property;

--3.
select last_name, first_name from owner
where city = 'Seattle';

--4.
select last_name, first_name from owner
where city != 'Seattle';

--5.
select property_id, office_num from property 
where SQR_FT <= 1400;

--6. 
select office_num, address from property
where bdrms = 3;

--7.
select property_id from PROPERTY p
inner join office o on o.office_num = p.OFFICE_NUM
where p.bdrms = 2 
and o.OFFICE_Name = 'StayWell-Georgetown';

--8.
select property_id from PROPERTY 
where MONTHLY_RENT between 1350 and 1750;

--9. 
select property_id from PROPERTY p
inner join OFFICE o on p.OFFICE_NUM = o.OFFICE_NUM 
where o.OFFICE_NAME = 'StayWell-Colombia City' 
and p.MONTHLY_RENT < 1500;

--10.
select property_id, category_number, est_hours, (est_hours*35) as estimated_cost from SERVICE_REQUEST;

--11.
select owner_num, last_name from OWNER
where state in ('NV', 'OR', 'ID');

--12.
select office_num, property_id, sqr_ft, monthly_rent from PROPERTY 
order by MONTHLY_RENT, sqr_ft;

--13.
select office_num, count(BDRMS ) from property
where bdrms = 3
group by OFFICE_NUM ;

select * from property
where bdrms = 3 ;



--14.
select sum(monthly_rent) from PROPERTY;

--15.
select owner_num, last_name from OWNER
where state = 'NV' 
or state = 'OR' 
or state = 'ID';


--16.
select * from SERVICE_REQUEST
where description like '%heating%';
delete from owner;
