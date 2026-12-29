public with sharing class LoanService {
    // Demo rules only, not real lending criteria
    public static Integer score(Decimal marks, Decimal income, Decimal amount) {
        Integer total = marks >= 75 ? 40 : (marks >= 60 ? 25 : 10);
        total += income >= 500000 ? 30 : (income >= 250000 ? 20 : 10);
        total += amount <= income * 3 ? 30 : 10;
        return total;
    }

    public static Decimal emi(Decimal amount, Decimal annualRate, Integer months) {
        Double r = annualRate / 1200;
        Double growth = Math.pow(1 + r, months);
        return Decimal.valueOf(amount * r * growth / (growth - 1)).setScale(2);
    }

    public static Integer scholarship(Decimal marks, Decimal income) {
        if (marks >= 90 && income <= 300000) return 50;
        if (marks >= 85 && income <= 500000) return 25;
        return 0;
    }

    public static void createReviewTasks(List<Loan_Application__c> loans) {
        List<Task> tasks = new List<Task>();
        for (Loan_Application__c a : loans) {
            tasks.add(new Task(WhatId = a.Id, Subject = 'Verify loan documents', ActivityDate = Date.today().addDays(2)));
        }
        insert tasks;
    }

    public static void evaluate(List<Loan_Application__c> loans) {
        for (Loan_Application__c a : loans) {
            if (a.Amount__c == null || a.Amount__c <= 0 || a.Annual_Income__c == null
                    || a.Marks__c == null || a.Course_Years__c == null
                    || a.Tenure_Months__c == null || a.Tenure_Months__c < 12 || a.Tenure_Months__c > 180) {
                a.addError('Enter amount, income, marks, course years and a tenure of 12 to 180 months.');
                continue;
            }
            a.Score__c = score(a.Marks__c, a.Annual_Income__c, a.Amount__c);
            a.Interest_Rate__c = a.Score__c >= 80 ? 8.5 : 10.5;
            a.Scholarship_Percent__c = scholarship(a.Marks__c, a.Annual_Income__c);
            a.Scholarship_Amount__c = a.Amount__c * a.Scholarship_Percent__c / 100;
            a.EMI__c = emi(a.Amount__c - a.Scholarship_Amount__c, a.Interest_Rate__c, a.Tenure_Months__c.intValue());
            a.Status__c = a.Score__c >= 70 ? 'Recommended' : (a.Score__c >= 50 ? 'Manual Review' : 'Not Eligible');
        }
    }

    // Repayment starts 6 months after the course ends
    public static void createSchedule(List<Loan_Application__c> loans) {
        List<Installment__c> rows = new List<Installment__c>();
        for (Loan_Application__c a : loans) {
            Date first = Date.today().addMonths(a.Course_Years__c.intValue() * 12 + 6);
            for (Integer i = 0; i < a.Tenure_Months__c; i++) {
                rows.add(new Installment__c(Loan__c = a.Id, Due_Date__c = first.addMonths(i), Amount__c = a.EMI__c));
            }
        }
        insert rows;
    }
}
