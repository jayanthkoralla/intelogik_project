import { LightningElement } from 'lwc';

export default class IncDecParentComp extends LightningElement {
  digitFromChildComponent = 0;

  incrementEventHandler(){
    this.digitFromChildComponent++;
  }

  decrementEventHandler(){
    this.digitFromChildComponent--;
  }
}