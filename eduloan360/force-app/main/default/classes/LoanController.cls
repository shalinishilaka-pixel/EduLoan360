public with sharing class LoanController {
    @AuraEnabled(cacheable=true)
    public static List<Loan_Application__c> getLoans() {
        return [SELECT Id, Name, Student_Name__c, Amount__c, Score__c, EMI__c, Status__c
            FROM Loan_Application__c WITH USER_MODE ORDER BY CreatedDate DESC LIMIT 50];
    }
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getSummary() {
        Decimal requested = 0;
        Decimal awarded = 0;
        Map<String, Integer> counts = new Map<String, Integer>();
        List<Loan_Application__c> loans = [SELECT Amount__c, Scholarship_Amount__c, Status__c
            FROM Loan_Application__c WITH USER_MODE LIMIT 2000];
        for (Loan_Application__c a : loans) {
            requested += a.Amount__c == null ? 0 : a.Amount__c;
            awarded += a.Scholarship_Amount__c == null ? 0 : a.Scholarship_Amount__c;
            Integer n = counts.get(a.Status__c);
            counts.put(a.Status__c, n == null ? 1 : n + 1);
        }
        return new Map<String, Object>{ 'total' => loans.size(), 'requested' => requested,
            'scholarships' => awarded, 'counts' => counts };
    }
    @AuraEnabled
    public static void approve(Id loanId) {
        update as user new Loan_Application__c(Id = loanId, Status__c = 'Approved');
    }
}
