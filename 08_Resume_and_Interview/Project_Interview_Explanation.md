# Interview Explanation – FinTech Manual Testing Project

## 1. Explain your project
"I prepared a manual testing portfolio for a simulated FinTech digital banking application. The application covers customer registration, login, KYC, account balance, beneficiary management, fund transfer, bill payment, and transaction history. My focus was to identify important business rules and design positive, negative, and boundary test cases for financial workflows."

If you have not executed the cases, say "I designed the test documentation" rather than "I tested the live application."

## 2. Why did you choose FinTech?
"Financial applications require high data accuracy and reliable transaction processing. Even a small issue in balance calculation, duplicate payment, or transaction history can affect customers. This domain helped me practice risk-based testing and end-to-end validation."

## 3. How would you test a fund transfer?
1. Verify login and approved KYC.
2. Verify beneficiary is active.
3. Enter a valid amount within balance and configured limits.
4. Confirm the transfer.
5. Verify the transaction reference and status.
6. Verify sender balance is reduced correctly.
7. Verify transaction history.
8. Verify receiver credit if the receiver side is available in the test scope.
9. Check retry/repeated-click behavior to prevent duplicate processing.
10. Verify failure handling and that a failed transfer does not permanently debit the account.

## 4. What negative cases would you test?
- Zero or negative amount
- Amount greater than available balance
- Amount above daily limit
- Invalid or inactive beneficiary
- Pending KYC
- Invalid OTP or expired session
- Duplicate submission
- Network interruption during confirmation
- Invalid bill reference

## 5. Severity vs priority example
A duplicate debit caused by one transfer request is Critical severity because it can cause financial loss, and normally High priority because it needs urgent correction. A minor alignment issue on the dashboard may be Low severity and Low priority.

## 6. What is BVA?
Boundary Value Analysis checks values at and around limits. If an illustrative transfer range is 1 to 50,000, test 0, 1, 2, 49,999, 50,000 and 50,001, subject to the actual currency precision and configured limit.

## 7. What is ECP?
Equivalence Partitioning divides input data into groups expected to behave similarly. For an amount field, possible groups are valid positive amounts within limit, zero/negative amounts, and amounts above the allowed limit.

## 8. What is RTM?
A Requirement Traceability Matrix maps requirements to test cases. It helps confirm that each requirement has test coverage and makes gaps visible.

## 9. How would you verify balance accuracy?
Compare the opening balance, successful debit/credit entries, fees, reversals, and closing balance against the approved test ledger or database records. Never infer a balance from the UI alone if an authorized independent reference is available.

## 10. What would you do if a transfer shows Pending?
Check the documented transaction lifecycle and wait interval, refresh/query the transaction status using approved channels, and avoid blindly submitting again. Verify whether a debit/hold already exists before retrying.
