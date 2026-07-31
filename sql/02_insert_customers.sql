-- =====================================================================
-- 02_insert_customers.sql
-- Purpose : Generate ~200 realistic customer records.
-- Run as  : psql -d banking_analytics -f 02_insert_customers.sql
-- =====================================================================

INSERT INTO customers (first_name, last_name, gender, date_of_birth, signup_date, city)
SELECT first_names[1+ floor(random()*array_length(first_names, 1))::int]
AS first_name,
last_names[1+ floor(random()* array_length(last_names, 1))::int]
AS last_name,
genders[1+ floor(random()*array_length(genders, 1))::int]
AS gender,
-- Date of birth: between 65 and 18 years ago
(CURRENT_DATE -(floor(random()*(65*365 - 18*365)+ 18*365))::int)
AS date_of_birth,
-- Signup date: within the last 5 years
(CURRENT_DATE - (floor(random()*5*365))::int)
AS signup_date,
cities[1+ floor(random()*array_length(cities,1))::int]
AS city
FROM generate_series(1,200),
LATERAL(
     SELECT
            ARRAY['Aarav','Vivaan','Aditya','Vihaan','Arjun','Reyansh','Sai','Krishna','Ishaan','Rohan',
                  'Ananya','Diya','Isha','Aadhya','Kiara','Myra','Saanvi','Priya','Neha','Anika',
                  'Rahul','Karan','Amit','Suresh','Rajesh','Vikram','Sanjay','Manoj','Deepak','Ashok',
                  'Pooja','Sneha','Kavya','Meera','Divya','Shreya','Nisha','Riya','Tanya','Simran']  AS first_names,
            ARRAY['Sharma','Verma','Gupta','Patel','Reddy','Nair','Iyer','Rao','Mehta','Kapoor',
                  'Singh','Kumar','Das','Chatterjee','Bose','Pillai','Menon','Naidu','Joshi','Agarwal']  AS last_names,
            ARRAY['Male','Female']  AS genders,
            ARRAY['Guntur','Hyderabad','Bengaluru','Chennai','Mumbai','Pune','Delhi','Kolkata',
                  'Vijayawada','Visakhapatnam','Ahmedabad','Jaipur','Lucknow','Nagpur','Indore',
                  'Coimbatore','Kochi','Chandigarh','Bhopal','Surat']  AS cities
    ) AS lookup;

-- verification
select COUNT(*) FROM customers;
SELECT * FROM customers LIMIT 10; 
