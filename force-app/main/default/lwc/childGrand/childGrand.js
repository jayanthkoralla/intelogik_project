import { LightningElement,api } from 'lwc';

export default class ChildGrand extends LightningElement {

  @api textFromHtml;
  childTextHandler(event){
    this.textFromHtml = event.detail.value;
    const eventChild = new CustomEvent('senddata',
      {
      detail : this.textFromHtml,
      bubbles : true,
      composed : true
    }
    )
    this.dispatchEvent(eventChild);
  }

  @api
  childClassMethod(){
    console.log('Child Class Method');
  }
}