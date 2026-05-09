SELECT * from users where banned ILIKE 'no';
SELECT * from trips where request_at::date BETWEEN'2013-10-01'::date and '2013-10-03'::date;

SELECT round((count(*) filter(where status ilike 'can%')::NUMERIC/count(*)::NUMERIC),2) "Cancellation Rate", tr.request_at as Day
from trips tr
join users client on tr.client_id=client.users_id 
join users driver on tr.driver_id=driver.users_id
where tr.request_at::date BETWEEN'2013-10-01'::date and '2013-10-03'::date
and client.banned ILIKE 'no' and driver.banned ILIKE 'no'
group by tr.request_at;




SELECT request_at, avg(*) from 