import { LightningElement } from 'lwc';

export default class ParentComponentScenario2 extends LightningElement {
  sendMessageEventHandler(event){
    alert("Alerts from parent JS");
    alert(event.detail.message);
  }
}