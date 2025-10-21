import { LightningElement } from 'lwc';

export default class PracticeChildToParentParent extends LightningElement {
  name;
  showNameTemplate = false;
  dataReceiverHandler(event) {
    console.log("coming here"); // Debug log
    console.log("Received event data:", event.detail.name); // Additional log
    this.name = event.detail.name;
    this.showNameTemplate = !!this.name;
}

}