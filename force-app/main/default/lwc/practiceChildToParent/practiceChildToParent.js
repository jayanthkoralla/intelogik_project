import { LightningElement,api } from 'lwc';

export default class PracticeChildToParent extends LightningElement {
  @api name;
  namePresent= false;
  
//   handleName(event) {
//     this.name = event.target.value;
//     console.log("Dispatching event with name:", this.name); // Debug log
//     const sendDataEvent = new CustomEvent('senddata', {
//         detail: { name: this.name }
//     });
//     this.dispatchEvent(sendDataEvent);
// }
testDispatch() {
  const testEvent = new CustomEvent('senddata', {
      detail: { name: 'Test Name' }
  });
  console.log("Test event dispatched.");
  this.dispatchEvent(testEvent);
}

  

}