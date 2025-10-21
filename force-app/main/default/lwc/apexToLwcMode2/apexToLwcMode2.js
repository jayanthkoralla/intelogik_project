import { LightningElement ,wire, track} from 'lwc';
import getAccounts from '@salesforce/apex/ApexToLwcMode1.getAccounts';

export default class ApexToLwcMode2 extends LightningElement {
  @track data;
  @track error;
  @wire(getAccounts)
  wiredAccounts({data,error}){
    if(data){
      this.data = data;
    }
    else if(error){
      this.error = error;
    }
  }
}