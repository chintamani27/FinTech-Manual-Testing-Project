-- Illustrative SQL checks for a hypothetical FinTech test database.
-- Table/column names are examples. Adjust to the actual schema.
-- Run only in an authorized test database, never production.

-- 1. Verify a transaction by its reference.
SELECT transaction_id, reference_no, amount, status, created_at
FROM transactions
WHERE reference_no = 'TEST-REF-1001';

-- 2. Check duplicate references (a reference should be unique if required).
SELECT reference_no, COUNT(*) AS record_count
FROM transactions
GROUP BY reference_no
HAVING COUNT(*) > 1;

-- 3. Review transactions for a test customer.
SELECT transaction_id, customer_id, amount, transaction_type, status, created_at
FROM transactions
WHERE customer_id = 1001
ORDER BY created_at DESC;

-- 4. Compare account balance with ledger totals.
-- Assumption: ledger_entries has signed_amount (+credit / -debit).
SELECT account_id, SUM(signed_amount) AS calculated_balance
FROM ledger_entries
WHERE account_id = 5001
GROUP BY account_id;

-- 5. Identify failed transactions that have debit ledger entries.
-- This query is a review aid; actual reversal/hold logic depends on the schema.
SELECT t.transaction_id, t.reference_no, t.status, l.signed_amount
FROM transactions t
JOIN ledger_entries l ON l.transaction_id = t.transaction_id
WHERE t.status IN ('FAILED', 'REJECTED')
  AND l.entry_type = 'DEBIT';

-- 6. Verify beneficiary records for a test customer.
SELECT beneficiary_id, customer_id, beneficiary_name, status
FROM beneficiaries
WHERE customer_id = 1001;

-- 7. Check transaction amounts that are zero or negative.
SELECT transaction_id, reference_no, amount
FROM transactions
WHERE amount <= 0;

-- 8. Count transaction statuses for test reporting.
SELECT status, COUNT(*) AS total
FROM transactions
GROUP BY status;
