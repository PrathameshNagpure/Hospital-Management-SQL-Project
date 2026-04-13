-- create database hospital_managment;
use hospital_managment;
select * from patients;

-- total number of registerd patients 

select count(*) as total_patients
from patients; 

-- provide the second patient row

select * from patients
limit 1 offset 1;

-- How many patient are recently register in last 30 days 
Select * 
From patients
Where registration_date >= (select max(registration_date) - interval 30 day from patients)
Order by registration_date desc;

-- insights >>
-- there is no patients registered in last 30 days 
-- reson >> reduse markating, bad reviews, no effincient utilisation of resorses 
-- and if this pattern continues there will be no new patients in future 

-- how many doctors are avilabel in the hospital 

select count(*) from doctors;

-- insights >> workforce of the hospital is 10

-- what are distinct specialization in the hospital 

select distinct specialization 
from doctors;

-- insights >> the hospital currently offers specilization of dermatology , pediatrics, oncology. 

-- sort the doctors based on experience and provide first and last name of doctor together 

select concat(first_name, ' ', last_name) as DR_name , specialization, years_experience as Total_experience  
from doctors
order by years_experience DESC;

-- insights >> there are lot of doctors who is highly expirensed 

-- find the doctors name ending with 'is'
select first_name 
from doctors
where first_name like '%is';

-- what is total number of rows in appointments table 
select count(*) 
from appointments ;

-- what is the appointment status distribution 

select status, count(appointment_id) as appointment_count 
from appointments
group by status;

-- provide me the status type whos count is more than 50 

select status, count(appointment_id) as appointment_count 
from appointments
group by status
having count(appointment_id) > 50;

-- find all the appointment in last 7 days 
select *
from appointments
where appointment_date >= (select max(appointment_date) - interval 7 day from patients)
order by appointment_date desc; 

-- find date wise count of status 
select appointment_date, status, count(*) 
from appointments
group by appointment_date, status 
order by appointment_date desc;

-- count treatments 

select count(*) 
from treatments;

-- most common treatment type 

select treatment_type, count(*) as treatment_count
from treatments
group by treatment_type
order by count(*) desc;


-- find minimum cost, maximum cost, avg cost of treatment 

select min(cost), max(cost), round(avg(cost), 2) as avg_cost  
from treatments;


select count(*) from billing;


-- payment status distribution 
select payment_status, count(*) as bill_count 
from billing 
group by payment_status;

-- insights >> 1. There are 69 bills payments are pending 
-- 2. there are 64 bills are already paid 
-- and 3. there are 67 bills are failed 

-- how many patients are registerd from each address?

select address, count(*) as patient_cnt 
from patients
group by address
order by patient_cnt desc;

-- insights >> 321 maple dr and 789 pine rd are the most residencial area, and localized area, strong referal/Network. 

-- What is the age distribution of patient? 

select * from patients; 


select patient_id, first_name, gender, 
timestampdiff(Year, date_of_birth, CURDATE()) as age 
from patients;

-- age group segmentation 18-35, 36-55, 56+

select
case 
	when timestampdiff(year, date_of_birth, CURDATE()) < 18 then 'Under18'
    when timestampdiff(year, date_of_birth, CURDATE()) between 18 and 35 then 'adults'
    when timestampdiff(year, date_of_birth, CURDATE()) between 36 and 55 then 'matured'
    else 'seniors'
end as age_group,
count(*) as patient_cnt
from patients
group by age_group 
order by patient_cnt;
   
-- which email domains are most commonly used by patients ?

select substring_index(email, '@', -1) as email_domain,
count(*) as patient_cnt
from patients
group by email_domain;


-- which month had higher patient registration ?

select year(registration_date) as year,
month(registration_date) as month,
count(*) as patient_cnt
from patients 
group by year, month;

select * from patients;

-- which medical specialization are most in demand based on appointment volume ?

select d.specialization, count(a.appointment_id) as demand 
from appointments as a 
join doctors as d
on a.doctor_id = d.doctor_id 
group by d.specialization
order by demand desc;

-- are critical specilization supported by senior experienced doctor or junior doctor
-- > 15 years is senior 
Select specialization, 
Count(*) as total_doctors,
Sum(case when years_experience >= 15 then 1 else 0 end) as 'senior_doctor',
Sum(case when years_experience < 15 then 1 else 0 end) as 'junior_doctor'
From doctors
Group by specialization;

-- make a master data appoitments with patient details and doctors specialization 


select a.appointment_id, 
concat(p.first_name, ' ', p.last_name) patient_name,
concat(d.first_name, ' ', d.last_name) dr_name,
d.specialization,
a.appointment_date, 
a.appointment_time,
a.reason_for_visit,
a.status
from appointments as a 
join doctors as d
on a.doctor_id = d.doctor_id
join patients as p
on a.patient_id = p.patient_id
order by a.appointment_date desc;

-- which doctors are overloaded and which have available capacity based on appointment volum

select concat(d.first_name, ' ', d.last_name) doctor_name, 
d.specialization,
count(a.appointment_id) total_load
from appointments a
left join doctors d
on a.doctor_id = d.doctor_id
group by doctor_name , d.doctor_id, d.specialization
order by total_load desc;

-- build a big masterdata where we can see the entire journy of a patient
-- from appointment > treatment > billing 

select a.appointment_id as appointment_id,
concat(p.first_name, ' ', p.last_name) as patient_name,
p.date_of_birth, p.gender,
concat(d.first_name, ' ', d.last_name) as doc_name,
d.doctor_id, 
d.specialization, 
b.bill_date, 
b.amount, 
b.payment_method,
b.payment_status
from patients p
join appointments a 
on p.patient_id = a.patient_id
join billing b 
on p.patient_id = b.patient_id
join doctors as d
on a.doctor_id = d.doctor_id 
order by b.bill_date desc
;

-- finance 
-- what is total revenue generated by company 

select round(sum(amount), 2)
from billing 
where payment_status = 'paid';


-- which paitents countribute the most revenu ??

select p.patient_id as id,
concat(p.first_name, ' ', p.last_name) as patient_name,
sum(b.amount) as amount_paid
from patients p
join billing b
on p.patient_id = b.patient_id
where b.payment_status = 'paid'
group by id, patient_name
order by amount_paid desc;


-- create RFM matics per patient using : last_visit, total_visit, paid_spend
-- label 'chamipons', 'loayal high value', 'risk'

WITH rfm AS (
  SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    MAX(a.appointment_date) AS last_visit,
    COUNT(DISTINCT a.appointment_id) AS frequency,
    COALESCE(SUM(CASE WHEN b.payment_status='Paid' THEN b.amount END),0) AS monetary
  FROM patients p
  LEFT JOIN appointments a ON a.patient_id = p.patient_id
  LEFT JOIN billing b ON b.patient_id = p.patient_id
  GROUP BY p.patient_id, patient_name
),
scored AS (
  SELECT
    *,
    DATEDIFF(CURDATE(), last_visit) AS recency_days,
    NTILE(4) OVER (ORDER BY DATEDIFF(CURDATE(), last_visit) ASC) AS r_score, -- lower recency better
    NTILE(4) OVER (ORDER BY frequency DESC) AS f_score,
    NTILE(4) OVER (ORDER BY monetary DESC) AS m_score
  FROM rfm
)
SELECT
  patient_id, patient_name,
  recency_days, frequency, monetary,
  r_score, f_score, m_score,
  CONCAT(r_score,f_score,m_score) AS rfm_code,
  CASE
    WHEN r_score >=3 AND f_score >=3 AND m_score >=3 THEN 'Champions'
    WHEN f_score >=3 AND m_score >=3 THEN 'Loyal High Value'
    WHEN r_score <=2 AND f_score <=2 THEN 'At Risk / Inactive'
    WHEN f_score >=3 THEN 'Frequent Visitors'
    WHEN m_score >=3 THEN 'High Spenders'
    ELSE 'Regular'
  END AS segment
FROM scored
ORDER BY monetary DESC, frequency DESC;



-- outlier detection
-- are there treatments with unusually high cost that require review
select treatment_id,
treatment_type,
cost
from treatments
where cost > (select avg(cost) + 2 *stddev(cost) from treatments);


-- Rank doctors by total appointment
SELECT
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  d.specialization,
  COUNT(a.appointment_id) AS total_appointments
FROM doctors d
JOIN appointments a
  ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, doctor_name, d.specialization
ORDER BY total_appointments DESC LIMIT 5;


-- Rank patients by total spending (VIP patients)
SELECT
  p.patient_id,
  CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
  SUM(b.amount) AS total_spent,
RANK() OVER(ORDER BY SUM(b.amount) DESC) as spending_rank
from patients p
join billing b
on p.patient_id = b.patient_id
where b.payment_status = 'Paid'
Group by p.patient_id, patient_name;



-- select treatement by frequency
SELECT
  treatment_type,
  COUNT(*) AS treatment_count,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS frequency_rank
FROM treatments
GROUP BY treatment_type;

-- are there appointment status that indicates patient disengagemnt risk ?

select status, 
count(*) as appointment_count
from appointments
group by status;

-- no show + cancelled > scheduled + completed >> high patient disangagement risk 