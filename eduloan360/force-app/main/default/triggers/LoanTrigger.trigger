trigger LoanTrigger on Loan_Application__c (before insert, before update, after insert, after update) {
    if (Trigger.isBefore && Trigger.isInsert) {
        LoanService.evaluate(Trigger.new);
        return;
    }
    if (Trigger.isInsert) {
        LoanService.createReviewTasks(Trigger.new);
        return;
    }
    List<Loan_Application__c> approved = new List<Loan_Application__c>();
    for (Loan_Application__c a : Trigger.new) {
        if (a.Status__c == 'Approved' && Trigger.oldMap.get(a.Id).Status__c != 'Approved') {
            if (Trigger.isBefore && !a.Documents_Verified__c) a.addError('Verify documents before approval.');
            approved.add(a);
        }
    }
    if (Trigger.isAfter) LoanService.createSchedule(approved);
}
