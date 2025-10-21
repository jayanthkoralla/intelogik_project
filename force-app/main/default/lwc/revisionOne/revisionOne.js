import { LightningElement, wire } from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';

import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';



export default class RevisionOne extends LightningElement {

  industryOptions = [];
  selectedIndustry = "";

  @wire(getObjectInfo, { objectApiName: ACCOUNT_OBJECT })
  objectInfo;

  @wire(getPicklistValues, {
          recordTypeId: '$objectInfo.data.defaultRecordTypeId',
          fieldApiName: INDUSTRY_FIELD
      })
    picklistHandler({ data, error }) {
      if (data) {
          this.industryOptions = data.values;
      } else if (error) {
          console.error(error);
      }
    }

    handleChange(event) {
      console.error('Inside Handle Change');
      this.selectedIndustry = event.detail.value;
  }
      
  mainCardTitle = "Parent Component";
  parentInputText = "";
  messageFromChild = "";
  count=0;
  textToShowOnButtonClick="";

  listOfCars=[{   "brandName": "Hyundai","Models":["i10","i20","creta"]},
    {"brandName":"Suzuki" ,"Models": ["ertiga","swift","Dezire"]},
    {"brandName":"Tata" ,"Models": ["Etios","Punch","harrier"]}]
  
  handleParentInput(event){
    console.error('inside handle parent input');
    this.parentInputText= event.target.value;
  }
  childEventHandler(event){
    console.error('inside change event handler');
    this.messageFromChild = event.detail.textToSend;
  }
  textChangeHandler(){
    this.count = this.count+1;

    this.textToShowOnButtonClick = "Odd Click " + this.count;
    if(this.count%2==0){
      this.textToShowOnButtonClick = "Even Click " + this.count;
    }
    if(this.count == 25){
      this.count = 0;
    }
    
  }
}