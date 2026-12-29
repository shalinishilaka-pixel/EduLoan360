# EduLoan 360: Smart Education Loan and Scholarship Management System
Education loan management on Salesforce (training project; the lending rules are invented).

## Flow
Apply > automatic score, interest rate and EMI > verify documents > approve > repayment schedule.

## Extras
- Scholarship: 50% for marks 90+ and income up to 3 lakh; 25% for marks 85+ and income up to 5 lakh
- A document verification task is created for each application
- Add `loanSummary` to the App page for the summary dashboard
- The summary covers up to 2000 applications

## Setup
    sf org login web --alias dev
    sf project deploy start --target-org dev
    sf org assign permset --name Loan_Officer --target-org dev
    sf apex run test --target-org dev --code-coverage --result-format human --wait 10

In Lightning App Builder, create an App page with `loanBoard`. Create applications from the Loan Applications tab.
