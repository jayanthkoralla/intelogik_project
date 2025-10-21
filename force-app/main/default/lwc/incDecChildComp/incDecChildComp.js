import { LightningElement,api } from 'lwc';

export default class IncDecChildComp extends LightningElement {
 
  incrementClickHandler(){
    const event = new CustomEvent('increment');
    this.dispatchEvent(event);
  }

  decrementClickHandler(){
    const event = new CustomEvent('decrement');
    this.dispatchEvent(event);
  }
}