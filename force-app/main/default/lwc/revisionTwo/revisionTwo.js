import { LightningElement,api } from 'lwc';

export default class RevisionTwo extends LightningElement {

  @api textfromparent;
  @api textEnteredInChild = "";

  inputTextHandler(event){
    this.textEnteredInChild = event.target.value;
    console.log("coming here inside event1111111111");
    this.callEventHandler();
    console.log("coming here inside event22222222222");
  }
  callEventHandler(){
    console.log("coming here inside event");
    const event = new CustomEvent('senddatafromchild',
      {
        detail: {
          textToSend:this.textEnteredInChild
        }
      }
    )
    this.dispatchEvent(event);
  }

}