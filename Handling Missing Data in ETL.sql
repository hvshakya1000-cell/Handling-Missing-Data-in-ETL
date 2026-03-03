create database handling;
use handling;

#### SECTION A – THEORETICAL QUESTIONS 

##Q1. What are the most common reasons for missing data in ETL pipelines?

# 1. Data Entry Errors: Users may skip fields or provide incomplete information during manual entry.
#System Integration Issues: Technical glitches or incompatible formats during data transfer between different systems.
#Sensor or Hardware Malfunctions: IoT devices or sensors failing to transmit data due to connectivity or power issues.
#Privacy Concerns: Customers intentionally leaving sensitive fields (like income) blank for privacy reasons.

## Q2. Why is blindly deleting rows with missing values considered a bad practice in ETL?

# 2. Information Loss: Deleting rows removes valid data in other columns, which could be vital for analysis.
#Introduction of Bias: If data is missing systematically (e.g., only high-income individuals hide their data), deleting those rows skews the results.
#Reduced Sample Size: In smaller datasets, blind deletion can significantly reduce the amount of data available for statistical significance.


## Q3. Explain the difference between:
# Listwise deletion
# Column deletion
#Also mention one scenario where each is appropriate.

# 3.Listwise Deletion: This involves removing the entire row (record) if even a single value is missing.
#Appropriate Scenario: When the missing value is in the "Target Variable" (the main thing you are trying to predict) and cannot be estimated.
#Column Deletion: This involves removing the entire attribute (feature) from the dataset for all records.
#Appropriate Scenario: When a specific column has a very high percentage of missing values (e.g., 70%+) making it useless for analysis.


## Q4. Why is median imputation preferred over mean imputation for skewed data such as income?

# 4. Outlier Sensitivity: The Mean is highly sensitive to extreme values (outliers); one billionaire in a dataset of average earners will pull the mean significantly higher.
#Stability: The Median represents the middle value and remains stable even if outliers exist, providing a more "typical" value for skewed data like Income.

## Q5. What is forward fill and in what type of dataset is it most useful?

# 5. Definition: Forward fill (ffill) propagates the last valid observation forward to the next missing cell.
#Usefulness: It is most useful in Time-Series datasets or ordered data where the value is likely to stay the same until the next change occurs (e.g., daily temperature or stock prices).

## Q6. Why should flagging missing values be done before imputation in an ETL workflow?

# 6.Data Lineage: Flagging allows analysts to distinguish between "real" data and "estimated" (imputed) data.
#Pattern Recognition: Once values are filled, the original pattern of "missingness" is lost; a flag preserves this information, which might be useful for predictive modeling.

## Q7. Consider a scenario where income is missing for many customers. How can this missingness itself provide business insights?

# 7. Behavioral Insights: If income is missing for a specific demographic, it might indicate a lack of trust or privacy concerns among those customers.
#Process Improvement: High rates of missing data in a specific field can highlight a broken UI/UX in the data collection form or a technical bug in the ETL pipeline.

### SECTION B – PRACTICAL QUESTIONS

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50),
    Monthly_Sales INT,
    Income INT,
    Region VARCHAR(20));
    
    
    INSERT INTO Customers (Customer_ID, Name, City, Monthly_Sales, Income, Region)
VALUES 
(101, 'Rahul Mehta', 'Mumbai', 12000, 65000, 'West'),
(102, 'Anjali Rao', 'Bengaluru', NULL, NULL, 'South'), -- NaN ki jagah NULL 
(103, 'Suresh Iyer', 'Chennai', 15000, 72000, 'South'),
(104, 'Neha Singh', 'Delhi', NULL, NULL, 'North'),
(105, 'Amit Verma', 'Pune', 18000, 58000, NULL), -- Region Missing [cite: 25, 28]
(106, 'Karan Shah', 'Ahmedabad', NULL, 61000, 'West'),
(107, 'Pooja Das', 'Kolkata', 14000, NULL, 'East'),
(108, 'Riya Kapoor', 'Jaipur', 16000, 69000, 'North');


select * from customers;


## Q8. Listwise Deletion 
#Remove all rows where Region is missing.
#Tasks:
#Identify affected rows
#Show the dataset after deletion
#Mention how many records were lost

# 8.
SELECT * FROM Customers WHERE Region IS NULL;

DELETE FROM Customers WHERE Region IS NULL;


## Q9. Imputation 
#Handle missing values in Monthly_Sales using:
#Forward Fill
#Tasks:
#Apply forward fill
#Show before vs after values
#Explain why forward fill is suitable here

# 9.
SELECT 
Customer_ID,
Name, 
Monthly_Sales AS Before_Value
from customers;

select 
Monthly_Sales
FROM Customers
where Monthly_sales is null = 0  
ORDER BY Customer_ID;

## Q10. Flagging Missing Data
#Create a flag column for missing Income.
#Tasks:
#Create Income_Missing_Flag (0 = present, 1 = missing)
#Show updated dataset
#Count how many customers have missing income


# 10. 
SELECT 
    Customer_ID,
    Income,
    CASE 
        WHEN Income IS NULL THEN 1 
        ELSE 0 
    END AS Income_Missing_Flag
FROM Customers;

SELECT COUNT(*) AS Missing_Income_Count 
FROM Customers 
WHERE Income IS NULL;
