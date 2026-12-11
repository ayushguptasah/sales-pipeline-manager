import { LightningElement, wire } from 'lwc';
import getPipeline from '@salesforce/apex/PipelineController.getPipeline';
export default class PipelineSummary extends LightningElement {
    rows;
    error;
    columns = [
        { label: 'Stage', fieldName: 'stage' },
        { label: 'Deals', fieldName: 'count', type: 'number' },
        { label: 'Amount', fieldName: 'total', type: 'currency' }
    ];
    @wire(getPipeline)
    wiredPipeline({ data, error }) {
        if (data) {
            this.rows = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.rows = undefined;
        }
    }
}