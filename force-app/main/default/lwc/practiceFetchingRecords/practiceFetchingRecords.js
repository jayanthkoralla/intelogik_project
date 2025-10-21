import { LightningElement , wire,track} from 'lwc';
import getRecords from '@salesforce/apex/PracticeFetchingRecordsClass.getRecords';
export default class PracticeFetchingRecords extends LightningElement {
    @track accounts;
    @track error;

    @wire(getRecords)
    wiredRecords({data,error}){
        console.log("this is from practice");
        console.log(data);
            if(data){
                this.accounts = data;
                console.log("accounts data is " + this.accounts);
                alert(this.accounts);
            }
            else if(error){
                this.error = error;
            }
        }
    }