import { LightningElement,track } from 'lwc';
import getRecords from '@salesforce/apex/PracticeGetRecordsOnButtonClickClass.getRecords'
export default class PracticeGetRecordsOnButtonClick extends LightningElement {
    @track accounts;
    @track error;
    fetchRecordsHandler(){
        getRecords().then(
            result => this.accounts = result
        ).catch(
            error => this.error = error 
        );
    }

}