import { LightningElement,wire } from 'lwc';
import DataTransfer from '@salesforce/messageChannel/DataTransfer__c'; // Replace with your message channel
import { subscribe,MessageContext } from 'lightning/messageService';


export default class LearnComponent1 extends LightningElement {
  @wire(MessageContext)
  messageContext;
  dataReceivedFromComponent ;
  renderedCallback(){
    subscribe(this.messageContext, DataTransfer, (message) => {
      console.log("test purpose");
      this.dataReceivedFromComponent = message.dataFromComponent
    });
  }
}