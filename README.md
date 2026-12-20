# FinTech Digital Banking Application – Manual Testing

## Project overview
This is a **portfolio-based manual testing project** for a simulated digital banking and payments platform. It demonstrates how a QA tester can plan, design, execute, document, and report tests for common financial workflows.

> **Important:** This repository contains a simulated project and illustrative test results/defects. It is not connected to a real bank, payment gateway, or production application. Do not present sample defects as bugs discovered in a real product.

## Modules in scope
1. User registration and login
2. KYC verification
3. Account balance
4. Beneficiary management
5. Fund transfer
6. Transaction history
7. Bill payments
8. Logout and session management

## Key testing coverage
- Functional testing: positive and negative flows
- UI validation and field validation
- Boundary Value Analysis (BVA)
- Equivalence Class Partitioning (ECP)
- Decision table and state transition thinking
- Integration-focused scenarios (transfer → balance → transaction history)
- Security-oriented functional checks (authorization, session timeout, masking)
- Database validation using sample SQL queries
- Defect reporting with severity, priority, steps, expected/actual result
- Requirement Traceability Matrix (RTM)

## Repository structure
```text
FinTech-Manual-Testing-Project/
├── README.md
├── 01_Project_Documentation/
│   ├── Project_Overview.md
│   └── Test_Plan.md
├── 02_Test_Scenarios/
│   └── Test_Scenarios.csv
├── 03_Test_Cases/
│   ├── Test_Cases.csv
│   └── Test_Cases_Quick_View.md
├── 04_Bug_Reports/
│   ├── Sample_Bug_Reports.md
│   └── Bug_Report_Template.md
├── 05_Test_Data/
│   ├── Test_Data.csv
│   └── Test_Data_Guidelines.md
├── 06_RTMs_and_Reports/
│   ├── RTM.csv
│   └── Test_Execution_Summary.md
├── 07_SQL_Testing/
│   └── SQL_Test_Queries.sql
└── 08_Resume_and_Interview/
    ├── Resume_Content.md
    └── Project_Interview_Explanation.md
```

## Suggested execution workflow
1. Read the project overview and test plan.
2. Review the requirements and test scenarios.
3. Prepare test data using fictional values only.
4. Execute each test case against a demo application or a clearly identified mock/sandbox.
5. Record actual results and Pass/Fail/Blocked status.
6. Raise defects only when you reproduce them.
7. Update the RTM and execution summary based on actual execution.

## Test case status definitions
- **Not Run:** Not yet executed.
- **Pass:** Actual result matches expected result.
- **Fail:** Actual result differs from expected result.
- **Blocked:** Execution cannot continue because of an environment or dependency issue.
- **Not Applicable:** Test does not apply to the current build/scope.

## Tools you can mention only if you actually used them
- Excel / Google Sheets: test cases, test data, RTM
- Jira: defect tracking (if you create and manage issues in Jira)
- SQL / MySQL: database validation (if you execute the queries against a test database)
- Postman: API testing (only if you actually test available APIs)

## Portfolio integrity
This is a documentation-led project. If you have not tested a running application, describe it as **test design and documentation for a simulated FinTech application**. Do not claim execution, defect discovery, Jira usage, or database testing unless you have performed those activities.
