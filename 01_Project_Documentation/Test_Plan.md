# Test Plan – FinTech Digital Banking Application

## 1. Test plan ID
TP-FIN-001

## 2. Objective
Verify that core customer banking workflows behave according to the defined portfolio requirements and that account balances and transaction records remain consistent.

## 3. Scope
Registration/login, KYC status, account balance, beneficiaries, fund transfer, transaction history, bill payment, logout/session handling.

## 4. Test approach
- Requirement analysis and test scenario preparation
- Positive and negative functional testing
- Boundary Value Analysis for amount and field limits
- Equivalence Partitioning for valid/invalid input classes
- Decision table checks for transfer eligibility
- End-to-end workflow checks
- UI and error-message validation
- Database checks only where a test database is available

## 5. Test environment
| Item | Planned setup |
|---|---|
| Application | Demo/mock FinTech application or approved sandbox |
| Browser | Chrome / Edge (record exact version during execution) |
| OS | Windows 11 (or environment actually used) |
| Test data | Fictional data only |
| Tracking | Spreadsheet; Jira only if configured and used |
| Database | MySQL-compatible test database only if access is provided |

## 6. Entry criteria
- Requirements/business rules are available.
- Test environment is accessible.
- Test account and fictional test data are prepared.
- Build is deployed and basic smoke checks pass.

## 7. Exit criteria
- All in-scope test cases have an execution status.
- Critical/high defects are documented and communicated.
- Failed cases are linked to reproducible defects where appropriate.
- RTM and execution summary are updated.
- Remaining risks and blocked tests are reported.

## 8. Test deliverables
- Test scenarios
- Test cases and test data
- Defect reports
- Requirement Traceability Matrix
- Test execution summary
- SQL validation examples

## 9. Risks and mitigations
| Risk | Mitigation |
|---|---|
| Payment status is asynchronous | Verify status after a reasonable configured interval; do not assume immediate settlement |
| Duplicate transfer on retry | Test repeated click/retry and verify idempotent behavior |
| Insufficient balance | Validate amount against available balance |
| Environment unavailable | Mark cases Blocked and record dependency |
| Sensitive data exposure | Use fictional data and verify masking |

## 10. Defect severity guide
- Critical: Unauthorized access, incorrect money movement, duplicate debit, major balance corruption.
- High: Core transfer/payment flow unavailable for valid users.
- Medium: Incorrect transaction details or recoverable workflow issue.
- Low: Cosmetic issue or minor text/alignment issue.

Priority is the urgency of fixing a defect and may differ from severity.
