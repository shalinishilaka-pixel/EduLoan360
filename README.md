# 🎓 EduLoan 360: Smart Education Loan and Scholarship Management System

EduLoan 360 is an education loan management app built on Salesforce. It scores each application, calculates the interest rate, scholarship and EMI, and creates the repayment schedule after approval.

> Training project: the lending rules are invented.

---

## 🚀 Features

### 📝 Automatic Evaluation
New applications get a score, interest rate, EMI and status (Recommended, Manual Review or Not Eligible).

### 🏅 Scholarship Calculator
- 50% for marks 90+ and income up to ₹3 lakh
- 25% for marks 85+ and income up to ₹5 lakh

### ✅ Verified Approval
A document verification task is created for each application. Approval is blocked until documents are marked as verified.

### 📅 Repayment Schedule
Monthly installments start 6 months after the course ends.

### 📊 Dashboard
`loanBoard` lists the latest 50 applications with an Approve button. `loanSummary` shows totals and status counts (up to 2000 applications).

---

## 🧮 Scoring Rules

| Factor | Condition | Points |
|---|---|---|
| Marks | 75+ / 60+ / below 60 | 40 / 25 / 10 |
| Income | ₹5 lakh+ / ₹2.5 lakh+ / lower | 30 / 20 / 10 |
| Loan amount | up to 3× income / more | 30 / 10 |

- Score 70+: Recommended. Score 50 to 69: Manual Review. Below 50: Not Eligible.
- Interest rate: 8.5% for scores 80+, otherwise 10.5%.
- EMI is calculated on the loan amount minus the scholarship.
- Tenure must be 12 to 180 months.

---

## 🛠 Built With

- **Apex**: business logic, trigger and tests
- **Lightning Web Components**: loan board and summary
- **Salesforce custom objects**: `Loan_Application__c`, `Installment__c`
- **Permission set**: `Loan_Officer`

---

## 📷 Demo

➡️ [Click here to watch the EduLoan 360 video]https://1drv.ms/v/c/521582bb67b2f4fb/IQAatsXyh53vTJSRbo-3ck5aAT02Q8V3nCrA6XWcDEQpdqw?e=aIgJ2N

---

## 📃 Documentation

📃 [Documentation on Google Drive]https://1drv.ms/b/c/521582bb67b2f4fb/IQCpm8VnSPLEQpqMWiZ8014CAW8yPrd1RYw9p-N1YFnb4b4?e=knUnGA



---

## 📦 Installation

You need the Salesforce CLI and a Salesforce org. Run these from the project folder:

```bash
sf org login web --alias dev
sf project deploy start --target-org dev
sf org assign permset --name Loan_Officer --target-org dev
sf apex run test --target-org dev --code-coverage --result-format human --wait 10
```

In Lightning App Builder, create an App page and add `loanBoard` and `loanSummary`. Create applications from the Loan Applications tab.
