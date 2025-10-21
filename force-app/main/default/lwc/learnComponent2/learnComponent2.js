import { LightningElement, api,wire} from 'lwc';
import DataTransfer from '@salesforce/messageChannel/DataTransfer__c'; // Replace with your message channel
import { publish,MessageContext } from 'lightning/messageService';

export default class LearnComponent2 extends LightningElement {
  @api textFromComponent='';
  @wire(MessageContext) 
  messageContext;
  componentTextHandler(event){
    this.textFromComponent = event.target.value;
    const message = {dataFromComponent : this.textFromComponent};
    publish(this.messageContext, DataTransfer, message);
  }
}