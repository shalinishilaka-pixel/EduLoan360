import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import getLoans from '@salesforce/apex/LoanController.getLoans';
import approve from '@salesforce/apex/LoanController.approve';

export default class LoanBoard extends LightningElement {
    @wire(getLoans) loans;
    error;
    columns = [
        { label: 'No', fieldName: 'Name' },
        { label: 'Student', fieldName: 'Student_Name__c' },
        { label: 'Amount', fieldName: 'Amount__c', type: 'currency', typeAttributes: { currencyCode: 'INR' } },
        { label: 'Score', fieldName: 'Score__c', type: 'number' },
        { label: 'EMI', fieldName: 'EMI__c', type: 'currency', typeAttributes: { currencyCode: 'INR' } },
        { label: 'Status', fieldName: 'Status__c' },
        { type: 'button', typeAttributes: { label: 'Approve', name: 'approve' } }
    ];

    async handleAction(event) {
        try {
            await approve({ loanId: event.detail.row.Id });
            this.error = undefined;
            await refreshApex(this.loans);
        } catch (e) {
            this.error = 'Approval failed. Check that documents are verified.';
        }
    }
}
