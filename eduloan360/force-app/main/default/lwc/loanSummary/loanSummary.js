import { LightningElement, wire } from 'lwc';
import getSummary from '@salesforce/apex/LoanController.getSummary';

export default class LoanSummary extends LightningElement {
    @wire(getSummary) summary;

    get bars() {
        const { counts = {}, total } = this.summary.data || {};
        return Object.keys(counts).map((name) => ({
            name,
            count: counts[name],
            percent: Math.round((counts[name] / total) * 100)
        }));
    }
}
