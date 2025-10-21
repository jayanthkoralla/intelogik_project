import { LightningElement } from 'lwc';

export default class HtmlToJs extends LightningElement {
  callJsCode(event){
    var dataReceived = event.target.value;
    alert("Data Received : " + dataReceived);    
  }
}