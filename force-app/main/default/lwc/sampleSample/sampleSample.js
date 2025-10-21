import { LightningElement,wire } from 'lwc';
import getAccountData from '@salesforce/apex/SendAccountData.getAccountData';

export default class SampleSample extends LightningElement {

  accountsReceived;
  @wire(getAccountData)
  showAccounts({data,error}){
    if(data){
      console.log('data from sample',data);
      this.accountsReceived = data;
    }
    if(error){
      console.log('error from sample',error);
    }
    }

  }