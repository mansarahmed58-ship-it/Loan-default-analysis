show variables like 'local_infile';
use loan_analysis;
select count(*) from loan_data;
load data local infile
"C:/Users/atifa/Downloads/loan default/Loan_default.csv"
into table loan_data
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\n'
ignore 1 rows;
select count(*) from loan_data;
select * from loan_data
limit 5;
select count(distinct loanid)
from loan_data;
select count(*)
from(
select loanid
from loan_data
group by loanid
having count(*)>1) as duplicates;
select count(*) as total_records,sum(age is null) as missing_age,sum(income is null) as
missing_income,sum(loanamount is null) as missing_loan_amount,sum(creditscore is null) as
missing_credit_score
from loan_data;
describe loan_data;
select avg(age) as borrowes
from loan_data;
select * from loan_data
limit 10;
select count(*) as total_records,
count(distinct loanid) as unique_loan_id
from loan_data;
select avg(income) as annual_income
from loan_data;
select avg(loanamount) as avg_loan
from loan_data;
select min(loanamount) as min_amount,max(loanamount) as max_amount
from loan_data;
select avg(creditscore) avg_score
from loan_data;
select avg(interestrate)
from loan_data;
select case
when age < 30 then 'young'
when age between 30 and 50 then 'middle-aged'
else 'senior'
end as age_category,
count(*) as total_borrowes,avg(loanamount) as avg_loan
from loan_data
group by age_category 
order by total_borrowes desc;
select case 
when age < 30 then 'young'
when age between 30 and 50 then 'middle-aged'
when age > 50 then 'senior' 
end as age_category,
count(*) as total_borrowes,sum(loanamount) as total_loan_amount
from loan_data
group by age_category
order by total_loan_amount desc;
select case
when loanamount< 50000 then 'small loan'
when loanamount between 50000 and 150000 then 'medium loan'
else 'large loan'
end as loan_category,
count(*) as total_borrowers,avg(creditscore) as avg_score
from loan_data
group by loan_category
order by avg_score desc;
select case
when loanamount < 50000 then 'small loan'
when loanamount between 50000 and 150000 then 'medium loan'
when loanamount > 150000 then 'large loan'
end as loan_category,
count(*) as total_borrowers,avg(income) as avg_income,avg(loanamount) as avg_loan,
sum(loanamount) as total_loan_amount,sum(case when creditscore>700 then 1 else 0 end)/count(*)*100 as high_credit_percentage
from loan_data
group by loan_category
order by total_loan_amount desc;
select case 
when loanamount < 50000 then 'small loan'
when loanamount between 50000 and 150000 then 'medium loan'
when loanamount > 150000 then 'large loan' end as loan_category,sum(
case when creditscore < 600 then 1 else 0 end) /count(*)*100 as low_credit_percentage,sum(case
when creditscore < 600 then 1 else 0 end ) as low_credit_borrowers,
count(*) as total_borrowers,avg(loanamount) as avg_amount
from loan_data
group by loan_category
having sum(case when creditscore < 600 then 1 else 0 end)/count(*)*100>25
order by low_credit_percentage desc;
select case
when loanamount < 50000 then 'small loan'
when loanamount between 50000 and 150000 then 'medium loan'
when loanamount > 150000 then 'large loan'
end as loan_category,
count(*) as total_borrowers,
sum(case when creditscore<600 then 1 else 0 end) as low_credit_percentage,
sum(case when creditscore<600 then 1 else 0 end)/count(*)*100,
sum(case when income >10000 then 1 else 0 end) as high_income,
avg(income) as avg_income,avg(loanamount) as avg_amount,sum(loanamount) as total_amount
from loan_data
group by loan_category
having sum(case when creditscore<600 then 1 else 0 end)/count(*)*100>25 and count(*)>10000
order by low_credit_percentage desc;
describe loan_data;
select employmenttype,avg(loanamount) as avg_amount,avg(income) as avg_income,count(*) as total_borrower
from loan_data
group by employmenttype
order by avg_amount desc;
select employmenttype,count(*) as total_borrowers,
sum(case when creditscore >700 then 1 else 0 end) as high_credit_borrowers,
100.0*sum(case when creditscore > 700 then 1 else 0 end)/count(*) as high_credit_percentage,
avg(creditscore)as avg_score
from loan_data
group by employmenttype
having sum(case when creditscore>700 then 1 else 0 end)/count(*)*100>40
order by high_credit_percentage desc;
select employmenttype,count(*) as total_borrowers,
sum(case when income > 100000 then 1 else 0 end) as high_income_borrowers,
sum(case when income >100000 then 1 else 0 end)/count(*)*100 as high_income_percentage,
avg(income) as avg_income,avg(creditscore) as avg_score
from loan_data
group by employmenttype
having sum(case when income>100000 then 1 else 0 end)/count(*)*100>30
order by high_income_percentage desc;
select employmenttype,count(*) as total_borrowers,
sum(case when creditscore<600 then 1 else 0 end) as risky_borrowers,
sum(case when creditscore<600 then 1 else 0 end)/count(*)*100 as risky_percentage,
avg(loanamount) as avg_amount,avg(income) as avg_income,sum(loanamount) as total_loan
from loan_data
group by employmenttype
having sum(case when creditscore<600 then 1 else 0 end)/count(*)*100>50
order by risky_percentage desc;
select employmenttype,count(*) as total_borrowers,
sum(case when creditscore>700 then 1 else 0 end) as above_700,
sum(case when creditscore <600 then 1 else 0 end) as below_600,
avg(case when creditscore >700 then loanamount end) as avg_loan_high_credit,
avg(case when creditscore <600 then loanamount end) as avg_loan_low_credit,
avg(loanamount) as avg_amount,sum(case when creditscore>700 then loanamount end)-
sum(case when creditscore<600 then loanamount end) as loan_amount_difference
from loan_data
group by employmenttype
having   sum(case when creditscore > 700 then 1 else 0 end)>=10000 and
sum(case when creditscore < 600 then 1 else 0 end)>=10000
order by avg_amount desc;
select employmenttype,count(*) as total_borrowers,
sum(case when creditscore>700 then 1 else 0 end) as high_credit_borrower,
sum(case when creditscore<600 then 1 else 0 end) as low_credit_borrower,
avg(case when creditscore>700 then loanamount end) as avg_loan_high_credit,
avg(case when creditscore <600 then loanamount end) as avg_loan_low_credit,
avg(case when creditscore>700 then loanamount end)-
avg(case when creditscore<600 then loanamount end) as loan_difference_amount
from loan_data
group by employmenttype
having sum(case when creditscore<600 then 1 else 0 end)/count(*)*100>=30
order by loan_difference_amount desc;
select employmenttype,count(*) as total_borrower,
sum(case when `Default`=1 then 1 else 0 end) as default_borrower,
sum(case when `Default`=0 then 1 else 0 end) as non_default_borrower,
round(sum(case when `Default`=1 then 1 else 0 end)/count(*))*100 as  default_percentage,
round(sum(case when `Default`=0 then 1 else 0 end)/count(*))*100 as non_default_percentage
from loan_data
group by employmenttype
having sum(case when `Default`=1 then 1 else 0 end)/count(*)*100>20
order by default_borrower desc;
select count(*) as total_borrower,
sum(case when `default` =1 then 1 else 0 end) as default_borrower,
sum(case when `Default`=0 then 1 else 0 end)as non_default_borrower,
round(sum(case when `Default`=1 then 1 else 0 end)/count(*),2)*100 as default_percentage,
round(sum(case when `Default`=0 then 1 else 0 end)/count(*),2)*100 as non_default_percentage,
case when creditscore<600 then 'low credit'
when creditscore between 600 and 700 then 'medium credit'
when creditscore >700 then 'high credit'
end as credit_score_category
from loan_data
group by case when creditscore<600 then 'low credit'
when creditscore between 600 and 700 then 'medium credit'
when creditscore >700 then 'high credit'
end
having 
count(*) >=10000
order by default_percentage desc;
select employmenttype,count(*) as total_borrower,
sum(case when `Default`=1 then 1 else 0 end) as default_borrower,
round(sum(case when `default`=1 then 1 else 0 end)/count(*),2)*100 as default_percentage,
avg(loanamount) as avg_amount,avg(income) as avg_income,
case 
when creditscore<600 then 'low credit'
when creditscore between 600 and 700 then 'medium credit'
when creditscore >700 then 'high credit'
end as credit_score_category
from loan_data
group by  employmenttype,credit_score_category
having count(*)>=5000 and round(sum(case when `Default`=1 then 1 else 0 end)/
count(*),2)*100>12
order by default_percentage desc;