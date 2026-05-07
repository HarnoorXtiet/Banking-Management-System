-- Primary keys are already declared inline in the schema (SERIAL PRIMARY KEY).
-- This file adds the remaining constraints: unique, check, and any additional foreign keys.

-- Unique Constraints
ALTER TABLE Customers ADD CONSTRAINT uq_customers_email UNIQUE (email);

-- Check Constraints
ALTER TABLE Accounts ADD CONSTRAINT chk_accounts_balance CHECK (balance >= 0);
ALTER TABLE Credit_Card_Details ADD CONSTRAINT chk_credit_card_details_credit_limit CHECK (credit_limit >= 0);
ALTER TABLE Credit_Card_Details ADD CONSTRAINT chk_credit_card_details_balance CHECK (balance >= 0);
