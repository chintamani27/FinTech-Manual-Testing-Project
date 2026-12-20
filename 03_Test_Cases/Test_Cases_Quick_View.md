# Test Cases – Quick View

The complete 28-case register is in `Test_Cases.csv`.

## Sample detailed test case

**Test Case ID:** TC014  
**Module:** Fund Transfer  
**Title:** Verify transfer with valid beneficiary and sufficient balance  
**Preconditions:**
- Customer is registered and logged in.
- KYC status is Approved.
- Beneficiary is active.
- Account has sufficient available balance.
- User is within configured transfer limits.

**Test steps:**
1. Open Fund Transfer.
2. Select the active beneficiary.
3. Enter a valid amount.
4. Review transfer details.
5. Confirm the transfer once.
6. Open account summary and transaction history.

**Expected result:**
- Transfer is accepted.
- A unique transaction reference is generated.
- Sender balance is reduced by the transfer amount and any applicable fee.
- Transaction history displays the correct details.

**Priority:** High  
**Severity if failed:** Potentially Critical, depending on the actual impact.  
**Execution status:** Not Run until executed against a test application.
