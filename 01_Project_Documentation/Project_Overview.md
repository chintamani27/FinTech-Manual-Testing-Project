# Project Overview – FinTech Digital Banking Application

## 1. Objective
The objective is to create a manual testing portfolio for a simulated digital banking platform. The project focuses on validating user-facing financial workflows, data accuracy, access control, and transaction consistency.

## 2. Application description
A customer can register, sign in, complete KYC, view account information, add beneficiaries, transfer funds, pay bills, and review transactions.

## 3. User roles
| Role | Permissions |
|---|---|
| Customer | Manage own profile, view own account, add beneficiaries, transfer funds, pay bills, view own transactions |
| Operations/Admin (conceptual) | Review KYC and operational records; must not access customer functions without authorization |

## 4. Business rules (assumptions for this portfolio)
1. A registered user must authenticate before accessing account information.
2. A customer must have approved KYC before initiating a transfer.
3. A beneficiary must be valid and active before a transfer can be submitted.
4. A transfer amount must be greater than zero.
5. A transfer must not exceed the available balance or configured transaction limit.
6. A successful transfer must debit the sender and create a corresponding transaction record.
7. A failed transfer must not debit the sender.
8. Transaction history must show the correct amount, date, reference, status, and direction.
9. Sensitive account details must be masked where appropriate.
10. A logged-out or expired session must not allow access to protected pages.

## 5. Out of scope
- Real payment gateway connectivity
- Real bank settlement and reconciliation
- Production KYC provider integration
- Regulatory certification or compliance approval
- Penetration testing and formal security audit
- Load testing unless a separate performance test environment is available

## 6. Assumptions and risks
- Requirements and limits are illustrative; confirm actual rules before testing a real application.
- Payment processing may involve asynchronous status updates.
- Network interruption can create uncertainty about transaction completion.
- Duplicate submission and retry behavior are high-risk areas.
- No real personal, banking, card, or identity data should be used.
