import { LightningElement,wire } from 'lwc';
import {MessageContext,subscribe} from 'lightning/messageService';
import customMessageChannel from '@salesforce/messageChannel/learningMessageChannel__c';


export default class ReceiveDataFromFirstComponent extends LightningElement {
    message;

    @wire(MessageContext)
    messageContextt;

    connectedCallback(){
        console.log("coming here");
        subscribe(this.messageContextt,customMessageChannel,(payload)=> this.message = payload.message);
        console.log(this.message);
    }
}