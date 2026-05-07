-- Function to get recent transactions for an account
CREATE OR REPLACE FUNCTION get_recent_transactions(p_account_id INT, p_limit INT)
RETURNS TABLE(
    transaction_id INT,
    amount DECIMAL,
    transaction_date TIMESTAMP,
    description VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT t.transaction_id, t.amount, t.transaction_date, t.description
    FROM Transactions t
    WHERE t.account_id = p_account_id
    ORDER BY t.transaction_date DESC
    LIMIT p_limit;
END;
$$;

-- Function to calculate the total value of transactions for an account
CREATE OR REPLACE FUNCTION calculate_total_transactions(p_account_id INT)
RETURNS DECIMAL
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN (SELECT SUM(amount) FROM Transactions WHERE account_id = p_account_id);
END;
$$;

-- Function to get all transactions for an account
CREATE OR REPLACE FUNCTION get_account_transactions(p_account_id INT)
RETURNS TABLE (
    transaction_id INT,
    account_id INT,
    transaction_type transaction_type_enum,
    amount DECIMAL(15, 2),
    transaction_date TIMESTAMP,
    description VARCHAR(255)
) 
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT t.transaction_id, t.account_id, t.transaction_type, t.amount, t.transaction_date, t.description
    FROM Transactions t
    WHERE t.account_id = p_account_id 
    ORDER BY t.transaction_date DESC;
END;
$$;
