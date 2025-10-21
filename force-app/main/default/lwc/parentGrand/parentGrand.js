import { LightningElement } from 'lwc';

export default class ParentGrand extends LightningElement {

  clickHandler(){
    const data = this.template.querySelector('c-child-grand');
    data.childClassMethod();
  }

}