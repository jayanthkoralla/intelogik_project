import { LightningElement } from 'lwc';
export default class PracticeParentScenario2 extends LightningElement {
    messageReceived;
    
receiveMessageHandler(event){
    console.log("controle is parent 1");
    this.messageReceived = event.detail.message;
}

}