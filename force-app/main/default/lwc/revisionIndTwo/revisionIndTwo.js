import { LightningElement,wire } from 'lwc';
import { subscribe,MessageContext } from 'lightning/messageService';
import SAMPLEMC from '@salesforce/messageChannel/SampleMessageChannel__c'; // Replace with your message channel


export default class RevisionIndTwo extends LightningElement {
  messageReceived ="";

  @wire(MessageContext)
  messageContext;

  connectedCallback() {
    this.subscribeData();
}


  subscribeData(){
    console.log("coming before subs");
      subscribe(this.messageContext, SAMPLEMC, (message) => {
        console.log("test purpose");
        this.messageReceived = message.dataFromCompOne
      });
      console.log("coming after subs");
    }
}