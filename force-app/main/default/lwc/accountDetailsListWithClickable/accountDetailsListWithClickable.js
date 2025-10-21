import { LightningElement, api } from 'lwc';
import NAME_FIELD from '@salesforce/schema/Account.Name';
export default class AccountDetailsListWithClickable extends LightningElement {
  @api recordId ;  
  fields = [NAME_FIELD];
  submitHandler(){
    alert("Record Saved");
    
  }

}