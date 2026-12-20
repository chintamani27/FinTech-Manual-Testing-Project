# Illustrative Defect Reports

> These are **hypothetical examples for practicing defect documentation**. They are not confirmed defects from a real application. Only move a defect to your actual portfolio as "Found" after reproducing it in a test environment.

## BUG-FIN-001 – Duplicate transfer submitted on repeated click
- **Module:** Fund Transfer
- **Title:** Duplicate debit occurs when Confirm is clicked multiple times
- **Environment:** Illustrative sandbox; record actual build/browser during real execution
- **Severity:** Critical
- **Priority:** High
- **Precondition:** Approved KYC user, active beneficiary, sufficient balance
- **Steps to reproduce:**
  1. Log in with a valid test account.
  2. Open Fund Transfer.
  3. Select a valid beneficiary and enter a valid amount.
  4. Click Confirm repeatedly or retry the same request in the controlled test environment.
  5. Check account balance and transaction history.
- **Expected result:** One request should create at most one debit and one transaction record.
- **Illustrative actual result:** Two debits/transaction records are created for one intended transfer.
- **Impact:** Customer may lose funds more than once for a single intended action.
- **Suggested evidence:** Redacted screenshots, timestamps, test account alias, transaction references. Never attach real credentials or account numbers.

## BUG-FIN-002 – Failed transfer reduces available balance
- **Module:** Fund Transfer / Account
- **Severity:** Critical
- **Priority:** High
- **Steps to reproduce:**
  1. Record the starting available balance in the test environment.
  2. Initiate a transfer designed to fail in the sandbox.
  3. Confirm the failure status.
  4. Recheck available balance and transaction history.
- **Expected result:** A failed transfer must not permanently reduce the available balance. Any temporary hold must follow the documented reversal process.
- **Illustrative actual result:** Balance remains reduced after the transaction is marked Failed.
- **Impact:** Incorrect balance and potential customer financial loss.

## BUG-FIN-003 – Transaction history displays incorrect amount
- **Module:** Transaction History
- **Severity:** High
- **Priority:** High
- **Steps to reproduce:**
  1. Complete a transfer using a known test amount.
  2. Open transaction history.
  3. Compare the displayed amount with the confirmation and account record.
- **Expected result:** The same transaction amount and currency are displayed consistently.
- **Illustrative actual result:** History displays a different amount from the confirmation.
- **Impact:** Customer receives misleading financial information.

## BUG-FIN-004 – Transfer option available while KYC is Pending
- **Module:** KYC / Fund Transfer
- **Severity:** High
- **Priority:** High
- **Steps to reproduce:**
  1. Sign in using a test profile with KYC status Pending.
  2. Navigate to Fund Transfer.
  3. Attempt to submit a transfer.
- **Expected result:** Transfer is blocked according to the stated business rule.
- **Illustrative actual result:** User can submit a transfer despite Pending KYC.
- **Impact:** Business rule and access control are not enforced.

## BUG-FIN-005 – Sensitive account digits are not masked
- **Module:** Account
- **Severity:** Medium (may be higher depending on exposure and policy)
- **Priority:** High
- **Steps to reproduce:**
  1. Sign in using a test account.
  2. Open account details.
  3. Inspect account number display.
- **Expected result:** Sensitive digits are masked according to the product's security requirements.
- **Illustrative actual result:** Full account number is visible to the customer interface.
- **Impact:** Unnecessary exposure of sensitive financial information.

## Defect lifecycle (typical)
New → Assigned → Open → Fixed → Retest → Verified → Closed

If the issue still exists after a fix, mark it Reopened. Actual workflow labels depend on the tracking tool/team.
