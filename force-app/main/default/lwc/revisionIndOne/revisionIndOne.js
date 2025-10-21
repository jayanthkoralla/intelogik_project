import { LightningElement,api,wire } from 'lwc';
import { publish,MessageContext } from 'lightning/messageService';
import SAMPLEMC from '@salesforce/messageChannel/SampleMessageChannel__c'; // Replace with your message channel

export default class RevisionIndOne extends LightningElement {

  @api sendOneData = "";

  @wire(MessageContext)
  messageContext;

  inputOneDataHandler(event){
    this.sendOneData = event.target.value;    
    console.log("1111111111111111");
    this.publishData();
    console.log("111111111111111122222222222222");
  }

  publishData(){

    console.log("1111111111111111222222222222222333333333333");
    const message = {
      dataFromCompOne: this.sendOneData
  };
  console.log("coming before publish");
    publish(this.messageContext, SAMPLEMC, message)
    console.log("coming after publish");
  }

}