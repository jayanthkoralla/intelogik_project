import { LightningElement,track } from 'lwc';
import getAccounts from '@salesforce/apex/ApexToLwcMode1.getAccounts';
export default class ApexToLwcMode3 extends LightningElement {
  @track resAccounts;
  @track error;
  getRecordHandler(){
    getAccounts()
    .then(
      result => {    
        console.log("control here1");
        this.resAccounts = result.filter(account => account.Phone != null);
        console.log(this.resAccounts.length);
        console.log("control here2");
      }
    )
    .catch(
      error => {
        this.error = error;
      }
    );
  }  
}