import { LightningElement, wire } from 'lwc';
import USER_ID from '@salesforce/user/Id';
import { getRecord } from 'lightning/uiRecordApi';
import NAME_FIELD from '@salesforce/schema/User.Name';


export default class GrandGrand extends LightningElement {
  dataReceived;
  userId = USER_ID;
  userName;
  @wire(getRecord,{recordId : '$userId',fields : [NAME_FIELD]})
  getUserName({error,data}){
    if (data) {
      this.userName = data.fields.Name.value;
  } else if (error) {
      console.error(error);
  }
  }
  dataFromGrandChildHandler(event){
    this.dataReceived = event.detail;
  }
}