CREATE TABLE loans_staging (
  LoanNr_ChkDgt text,
  Name text,
  City text,
  State text,
  Zip text,
  Bank text,
  BankState text,
  NAICS text,
  ApprovalDate text,
  ApprovalFY text,
  Term text,
  NoEmp text,
  NewExist text,
  CreateJob text,
  RetainedJob text,
  FranchiseCode text,
  UrbanRural text,
  RevLineCr text,
  LowDoc text,
  ChgOffDate text,
  DisbursementDate text,
  DisbursementGross text,
  BalanceGross text,
  MIS_Status text,
  ChgOffPrinGr text,
  GrAppv text,
  SBA_Appv text
);


SELECT * FROM loans_staging;


SELECT
  (NULLIF(trim(LoanNr_ChkDgt), '')::numeric)::bigint       AS LoanNr_ChkDgt,
  trim(Name)                                              AS Name,
  trim(City)                                              AS City,
  trim(State)                                             AS State,
  trim(Zip)                                               AS Zip,
  trim(Bank)                                              AS Bank,
  trim(BankState)                                         AS BankState,
  NULLIF(trim(NAICS), '')::integer                        AS NAICS,
  NULLIF(trim(ApprovalDate), '')::date                    AS ApprovalDate,
  NULLIF(trim(ApprovalFY), '')::smallint                  AS ApprovalFY,
  NULLIF(trim(Term), '')::integer                         AS Term,
  NULLIF(trim(NoEmp), '')::smallint                       AS NoEmp,
  NULLIF(trim(NewExist), '')::smallint                    AS NewExist,
  NULLIF(trim(CreateJob), '')::smallint                   AS CreateJob,
  NULLIF(trim(RetainedJob), '')::smallint                 AS RetainedJob,
  trim(FranchiseCode)                                     AS FranchiseCode,
  trim(UrbanRural)                                        AS UrbanRural,
  CASE WHEN upper(trim(RevLineCr))='Y' THEN true WHEN trim(RevLineCr)='' THEN NULL ELSE false END AS RevLineCr,
  CASE WHEN upper(trim(LowDoc))='Y' THEN true WHEN trim(LowDoc)='' THEN NULL ELSE false END       AS LowDoc,
  NULLIF(trim(ChgOffDate), '')::date                     AS ChgOffDate,
  NULLIF(trim(DisbursementDate), '')::date               AS DisbursementDate,
  NULLIF(REGEXP_REPLACE(trim(DisbursementGross), '[\$\,\s]+', '', 'g'),'')::numeric(15,2) AS DisbursementGross,
  NULLIF(REGEXP_REPLACE(trim(BalanceGross), '[\$\,\s]+', '', 'g'),'')::numeric(15,2)       AS BalanceGross,
  trim(MIS_Status)                                        AS MIS_Status,
  NULLIF(REGEXP_REPLACE(trim(ChgOffPrinGr), '[\$\,\s]+', '', 'g'),'')::numeric(15,2)        AS ChgOffPrinGr,
  NULLIF(REGEXP_REPLACE(trim(GrAppv), '[\$\,\s]+', '', 'g'),'')::numeric(15,2)              AS GrAppv,
  NULLIF(REGEXP_REPLACE(trim(SBA_Appv), '[\$\,\s]+', '', 'g'),'')::numeric(15,2)             AS SBA_Appv
FROM loans_staging
ORDER BY LoanNr_ChkDgt;




CREATE TABLE IF NOT EXISTS loans_final (
  LoanNr_ChkDgt    bigint PRIMARY KEY,
  Name             text,
  City             text,
  State            varchar(5),
  Zip              varchar(20),
  Bank             text,
  BankState        varchar(5),
  NAICS            integer,
  ApprovalDate     date,
  ApprovalFY       smallint,
  Term             integer,
  NoEmp            smallint,
  NewExist         smallint,
  CreateJob        smallint,
  RetainedJob      smallint,
  FranchiseCode    text,
  UrbanRural       text,
  RevLineCr        boolean,
  LowDoc           boolean,
  ChgOffDate       date,
  DisbursementDate date,
  DisbursementGross numeric(15,2),
  BalanceGross     numeric(15,2),
  MIS_Status       text,
  ChgOffPrinGr     numeric(15,2),
  GrAppv           numeric(15,2),
  SBA_Appv         numeric(15,2)
);



BEGIN;

INSERT INTO loans_final (
  LoanNr_ChkDgt, Name, City, State, Zip, Bank, BankState, NAICS,
  ApprovalDate, ApprovalFY, Term, NoEmp, NewExist, CreateJob, RetainedJob,
  FranchiseCode, UrbanRural, RevLineCr, LowDoc, ChgOffDate, DisbursementDate,
  DisbursementGross, BalanceGross, MIS_Status, ChgOffPrinGr, GrAppv, SBA_Appv
)
SELECT
  (NULLIF(trim(LoanNr_ChkDgt), '')::numeric)::bigint,
  trim(Name),
  trim(City),
  trim(State),
  trim(Zip),
  trim(Bank),
  trim(BankState),
  NULLIF(trim(NAICS), '')::integer,
  NULLIF(trim(ApprovalDate), '')::date,
  NULLIF(trim(ApprovalFY), '')::smallint,
  NULLIF(trim(Term), '')::integer,
  NULLIF(trim(NoEmp), '')::smallint,
  NULLIF(trim(NewExist), '')::smallint,
  NULLIF(trim(CreateJob), '')::smallint,
  NULLIF(trim(RetainedJob), '')::smallint,
  trim(FranchiseCode),
  trim(UrbanRural),
  CASE WHEN upper(trim(RevLineCr)) = 'Y' THEN true WHEN trim(RevLineCr) = '' THEN NULL ELSE false END,
  CASE WHEN upper(trim(LowDoc)) = 'Y' THEN true WHEN trim(LowDoc) = '' THEN NULL ELSE false END,
  NULLIF(trim(ChgOffDate), '')::date,
  NULLIF(trim(DisbursementDate), '')::date,
  NULLIF(REGEXP_REPLACE(trim(DisbursementGross), '[\$\,\s]+', '', 'g'),'')::numeric(15,2),
  NULLIF(REGEXP_REPLACE(trim(BalanceGross), '[\$\,\s]+', '', 'g'),'')::numeric(15,2),
  trim(MIS_Status),
  NULLIF(REGEXP_REPLACE(trim(ChgOffPrinGr), '[\$\,\s]+', '', 'g'),'')::numeric(15,2),
  NULLIF(REGEXP_REPLACE(trim(GrAppv), '[\$\,\s]+', '', 'g'),'')::numeric(15,2),
  NULLIF(REGEXP_REPLACE(trim(SBA_Appv), '[\$\,\s]+', '', 'g'),'')::numeric(15,2)
FROM loans_staging;

-- if all good:
COMMIT;



-- TASK - 1 
-- Explore DDL & DML COMMANDS

ALTER TABLE loan_details RENAME COLUMN loannr_chkdgt TO LoanNumber;

-- DDL - Adding Derived Columns
ALTER TABLE loan_details ADD COLUMN risk_flag VARCHAR(12);
ALTER TABLE loan_details ADD COLUMN disb_bucket VARCHAR(30);

-- DML - Populating Derived Columns
-- Risk Flag Column
UPDATE loan_details
SET risk_flag =
  CASE
    WHEN chgoffdate IS NOT NULL THEN 'HIGH'
    WHEN mis_status IS NOT NULL AND upper(trim(mis_status)) = 'CHGOFF' THEN 'HIGH'
    WHEN lowdoc = true THEN 'HIGH'
    WHEN disbursementgross > 1000000 THEN 'MEDIUM'
    ELSE 'LOW'
  END
WHERE risk_flag IS NULL OR risk_flag = 'UNKNOWN';


-- Creating Index For Faster Lookup
CREATE INDEX IF NOT EXISTS idx_loans_mis_status ON loan_details (mis_status);
CREATE INDEX IF NOT EXISTS idx_loans_risk_flag ON loan_details (risk_flag);




-- Disb_amount Column
UPDATE loan_details
SET disb_bucket =
  CASE
    WHEN disbursementgross IS NULL THEN 'UNKNOWN'
    WHEN disbursementgross = 0 THEN 'ZERO'
    WHEN disbursementgross < 100000 THEN 'Small (<100k)'
    WHEN disbursementgross >= 100000 AND disbursementgross < 200000 THEN 'Medium (100k-200k)'
    WHEN disbursementgross >= 200000 AND disbursementgross <= 1000000 THEN 'Large (200k-1M)'
    WHEN disbursementgross > 1000000 THEN 'Very Large (>1M)'
    ELSE 'UNKNOWN'
  END
WHERE disb_bucket IS NULL;


-- JOINS

-- Multiple Borrowers in Same City
SELECT 
	name, 
	city, 
	COUNT(*) 
FROM loan_details 
GROUP BY city, name 
ORDER BY COUNT(*) DESC;


-- Total Loans From City
SELECT city, count(*) AS loans_in_city
FROM loan_details
GROUP BY city
HAVING count(*) > 1
ORDER BY loans_in_city DESC
LIMIT 50;



-- Same name but different loannumber
SELECT a.name,
       a.loannumber AS loan_a,
       b.loannumber AS loan_b,
       a.city
FROM loan_details a
JOIN loan_details b
  ON lower(trim(a.name)) = lower(trim(b.name))
 AND a.loannumber <> b.loannumber
LIMIT 50;

-- Count of Duplicated names
SELECT lower(trim(name)) AS norm_name, count(*) AS occurrences
FROM loan_details
GROUP BY norm_name
HAVING count(*) > 1
ORDER BY occurrences DESC
LIMIT 50;



-- TASK - FINDING IMPORTANT KEY METRICS
/*
	MIS_Status → historical outcome (PIF vs CHGOFF)
	LowDoc → documentation quality
	Term / term_months → how long the loan runs
	DisbursementGross → loan size (risk exposure)
	BalanceGross → leftover balance
	ChgOffDate → if loan was ever charged off
	NoEmp → business size
	NewExist → new vs existing business
	NAICS → industry risk
*/

-- Analysis With Key Metrics

-- TOP 10 States by chgoff_pct
SELECT state,
       count(*) AS total_loans,
       SUM(CASE WHEN upper(trim(mis_status)) = 'CHGOFF' THEN 1 ELSE 0 END) AS chgoff_count,
       ROUND(100.0 * SUM(CASE WHEN upper(trim(mis_status)) = 'CHGOFF' THEN 1 ELSE 0 END) / NULLIF(count(*),0), 2) AS chgoff_pct
FROM loan_details
GROUP BY state
ORDER BY chgoff_pct DESC
LIMIT 10;




-- Check whether risk_flag maps correctly to actual defaults
SELECT risk_flag,
       count(*) AS cnt,
       SUM(CASE WHEN upper(trim(mis_status)) = 'CHGOFF' THEN 1 ELSE 0 END) AS chgoff_cnt,
       ROUND(100.0 * SUM(CASE WHEN upper(trim(mis_status)) = 'CHGOFF' THEN 1 ELSE 0 END) / NULLIF(count(*),0), 2) AS chgoff_pct
FROM loan_details
GROUP BY risk_flag
ORDER BY chgoff_pct DESC NULLS LAST;



-- Top 10 Industries by disbursement gross
SELECT 
	name,
	SUM(disbursementgross) AS total_disbursement
FROM loan_details
GROUP BY name
ORDER BY total_disbursement DESC LIMIT 10;


-- Default Rate by "LowDoc"
SELECT 
    lowdoc,
    COUNT(*) AS total,
    SUM(CASE WHEN mis_status = 'CHGOFF' THEN 1 ELSE 0 END) AS defaults,
    ROUND(
        100.0 * SUM(CASE WHEN mis_status = 'CHGOFF' THEN 1 ELSE 0 END) 
        / NULLIF(COUNT(*), 0), 
        2
    ) AS default_pct
FROM loan_details
GROUP BY lowdoc
ORDER BY default_pct DESC;



-- Top 10 Ideal Loan Applications
SELECT
    loannumber,
    name,
    state,
    disbursementgross,
    balancegross,
    mis_status,
    ROW_NUMBER() OVER (ORDER BY disbursementgross DESC) AS rank_by_disbursement
FROM loan_details
WHERE mis_status IS NOT NULL
  AND upper(trim(mis_status)) <> 'CHGOFF'
ORDER BY rank_by_disbursement
LIMIT 10;


-- Top 3 Low-Risk Customers Based on Balance & Risk Flag
SELECT *
FROM (
    SELECT
        loannumber,
        name,
        state,
        balancegross,
        risk_flag,
        ROW_NUMBER() OVER (
            ORDER BY balancegross DESC
        ) AS balance_rank
    FROM loan_details
    WHERE risk_flag = 'LOW'
      AND upper(trim(mis_status)) <> 'CHGOFF'
) ranked
WHERE balance_rank <= 3;


-- Final Query
-- Create a view
CREATE OR REPLACE VIEW vw_loan_eligibility AS
SELECT
    *,
    CASE
        WHEN mis_status IS NOT NULL AND upper(trim(mis_status)) = 'CHGOFF' THEN 'DECLINED'
        WHEN lowdoc = true THEN 'DECLINED'
        WHEN term > 180 THEN 'DECLINED'
        WHEN risk_flag = 'HIGH' THEN 'DECLINED'
        ELSE 'APPROVED'
    END AS loan_eligibility
FROM loan_details;


-- Check Total Approved & Rejected Loans
SELECT loan_eligibility, COUNT(*)
FROM vw_loan_eligibility
GROUP BY loan_eligibility;


-- Show A List Of Applicants Eligible For Loan
-- We can add filters using "where" to see loan approval via states filter or any other filters
SELECT
    loannumber,
    name,
    disbursementgross,
    ROW_NUMBER() OVER (ORDER BY disbursementgross DESC) AS rank_by_amount
FROM vw_loan_eligibility
WHERE loan_eligibility = 'APPROVED'
LIMIT 10;



