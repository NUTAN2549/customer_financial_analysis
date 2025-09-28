-- 1. Retrieve all records from the Customers table.
   select * from customers;

-- 2. total no of customers
   select count(*) from customers;

-- 3.Retrieve only the FirstName and LastName of all customers. 
   select FirstName,LastName,Status 
   from customers;
   
-- 4.Retrieve all customers from the "North America" region.
   select * from customers 
   where region="North America";
   
-- 5. Count customers who have an "Active" status.
  select count(*) from customers
  where status = "Active";

-- 6. Retrieve all active customers from the Europe region.
  select count(*)subscriptions
  from customers
  where region="Europe" and Status="Active";
  
-- 7.Find customers who joined between January 1, 2021 and December 31,2021.
  SELECT  count(*)
  from customers
  where JoinDate between '2021-01-01' and '2021-12-31';
  
-- 8.Find customers who joined after January 1, 2021.
  select count(*) from customers where JoinDate > '01-01-2001';
  
-- 9.Count of customers who are having an email id containing example
  select count(*) from customers where Email LIKE '%_example%';

-- 10. Count the number of subscriptions with an "Annual" plan type.
  select count(*) as AnnualSubscriptions
  from subscriptions 
  where  PlanType =  'Annual' ;
  
-- 11. Retrieve all transactions where the amount id greater than $100.
  select * from transactions where Amount>100 ;
 
-- 12.Calculate the average amount of all transactions.
  select avg(amount) from transactions;
  
-- 13. Retrieve all transactions along with the first, last names, Transaction ID, Transaction amount of the customers who made them
  select c.FirstName,c.LastName,t.TransactionID,T.amount 
  from customers as c
  join transactions as t 
  on c.CustomerID=t.CustomerID;
  
-- 14.Retrieve the five most recent transactions from the Transactions table. 
 Select * from Transactions order by TransactionID desc , TransactionDate desc limit 5;
 
-- 15.Retrieve all the reason for churn 
 select distinct reason  from churn;
 
-- 16.List  the churn reasons and customer left for each of these reasons.
 select count(*), reason  from churn
 group by reason;
 
 -- 17. Retrieve custID,fullname,email,plantype
 
  select c.CustomerID,concat(c.FirstName," ",c.LastName) as FullName,c.email,s.PlanType
  from customers as c
  join subscriptions as s
  on c.CustomerID=s.CustomerID ;
  
-- 20. Retrive all customers who have not made any transactions with us.
  select count(c.CustomerID) 
  from customers as c
  left join transactions as t
  on c.CustomerID=t.CustomerID
  where TransactionID is null ;
  
  -- 21. Find out the customers who have more than one subcrition
  select count(c.CustomerID) 
  from customers as c
  join subscriptions as s
  on c.CustomerID=s.CustomerID
  where PlanType in ("Anual","Monthly") ;
 
 -- 22. How many transactions made in last 6 months
 
  SELECT COUNT(*) AS TotalTransactions
  FROM transactions
  WHERE TransactionDate >= DATE_SUB('2024-12-31', INTERVAL 6 MONTH);
      

-- 23. Find the customer full names, who had an annual plan and then churned

  SELECT DISTINCT c.CustomerID, FirstName, LastName 
  FROM Customers as c
  JOIN Subscriptions as s
  ON c.CustomerID = s.CustomerID 
  JOIN Churn as ch
  ON c.CustomerID = ch.CustomerID
  WHERE PlanType = 'Annual';

-- 24. Calculate the total reveue by region

  SELECT Region, SUM(Amount) AS TotalRevenue 
  FROM Customers as c
  JOIN Transactions as t
  ON c.CustomerID = t.CustomerID
  GROUP BY Region;

-- 25. How many customers are there who do not have any subscription
      
  SELECT * FROM Customers 
  WHERE CustomerID NOT IN (SELECT CustomerID FROM Subscriptions);


-- 26. Identify churn reason by region & rank them by count
 
  select c.Region,ch.Reason,
  dense_rank() over (partition by c.Region order by count(*) desc) as 'dense_rank'
  from customers c
  join churn as ch
  on c.CustomerID = ch.CustomerID
  group by c.Region,ch.Reason
  order by c.Region,'dense_rank';
  
-- 27. for each month in 2024,show number of churn & total transaction value
 
  select  DATE_FORMAT(t.transactiondate,'%y-%m') as Month,
  count(distinct ch.customerID) as Churn_Count,
  sum(t.amount) as Total_Transactions
 
  from Transactions as  t LEFT JOIN Churn as ch
  on t.CustomerID = ch.CustomerID and date_format(t.transactiondate,'%y-%m')
  where year(t.transactiondate) = 2024
  Group by Month order by Month ;
 
-- 28. Identify the customer who made purchase after their subscription ended
 
  Select FirstName,LastName from customers where CustomerID in
  (select Distinct  t.CustomerID
  from Transactions as  t  JOIN subscriptions as s
  on t.CustomerID = s.CustomerID 
  where t.transactiondate>s.EndDate AND t.TransactionType = "Purchase");
  
-- 29. List customer names & dates if their subscription ended before they churned.
  SELECT c.FirstName, s.EndDate, ch.churnDate
  FROM  customers as c
  join churn as ch
  on c.CustomerID = ch.CustomerID 
  join subscriptions as s
  on s.CustomerID = ch.CustomerID 
  WHERE s.EndDate < churnDate;
  
 -- 30. count customers who have not any subscription
  select count(c.CustomerID) 
  from customers as c
  left join subscriptions as s
  on c.CustomerID=s.CustomerID
  where subscriptionID is null ;
  
  
  
  
  
  
  
  
  
  
  
  