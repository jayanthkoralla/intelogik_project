import { LightningElement,api } from 'lwc';

export default class ChildComponentScenario2 extends LightningElement {
  
  @api message = 'Message written in child component';
  buttonClickHandler(){
    const event = new CustomEvent('sendmessage',{
      detail :{
        message : this.message
      }
    });

    this.dispatchEvent(event); 
  }

  

}