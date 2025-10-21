import { LightningElement,wire } from 'lwc';
import {publish,MessageContext} from 'lightning/messageService';
import customMessageChannel from '@salesforce/messageChannel/learningMessageChannel__c';
export default class SendDataToSecondComponent extends LightningElement {
    @wire(MessageContext)
    messageContext;
    
    message;
    handleInputChange(event){
        this.message = event.target.value;
        console.log(this.message);
        var payload = {message : this.message};
        console.log("coming first 1");
        publish(this.messageContext,customMessageChannel,payload);
        console.log("coming here first comp");
    }
}