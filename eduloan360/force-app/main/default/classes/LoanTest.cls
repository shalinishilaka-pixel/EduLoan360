@IsTest
private class LoanTest {
    @IsTest
    static void awardsScholarshipAndCreatesTask() {
        Loan_Application__c a = new Loan_Application__c(Student_Name__c = 'Topper', Amount__c = 200000,
            Annual_Income__c = 250000, Marks__c = 92, Course_Years__c = 1, Tenure_Months__c = 12);
        insert a;
        Assert.areEqual(100000, [SELECT Scholarship_Amount__c FROM Loan_Application__c WHERE Id = :a.Id].Scholarship_Amount__c);
        Assert.areEqual(1, [SELECT COUNT() FROM Task WHERE WhatId = :a.Id]);
    }
    @IsTest
    static void scoresThenApprovesOnlyAfterVerification() {
        Loan_Application__c a = new Loan_Application__c(Student_Name__c = 'Test', Amount__c = 400000,
            Annual_Income__c = 600000, Marks__c = 82, Course_Years__c = 1, Tenure_Months__c = 24);
        insert a;
        Assert.areEqual('Recommended', [SELECT Status__c FROM Loan_Application__c WHERE Id = :a.Id].Status__c);

        a.Status__c = 'Approved';
        Assert.isFalse(Database.update(a, false).isSuccess(), 'Unverified loan must be blocked');

        a.Documents_Verified__c = true;
        update a;
        Assert.areEqual(24, [SELECT COUNT() FROM Installment__c WHERE Loan__c = :a.Id]);
    }
}
