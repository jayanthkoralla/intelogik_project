import { LightningElement } from 'lwc';
import receiveData from '@salesforce/apex/HandleDataFromLwc.receiveData';

export default class ReceiveRecordFromLwc extends LightningElement {
  messageReceived;
  error;
  accName='';
  accPhone='';
  interval;
  isClicked = false;
  isResponseShown = false; // Track whether response is shown
  
  
  sendDataHandler(){
    
    console.log("control here");
    receiveData({ name: this.accName, phone: this.accPhone })
    .then(result =>{ 
      this.isResponseShown = false;
      this.isClicked =true;
      let count = 0; // Initialize counter

      this.interval = setInterval(() => {
        count++;
        if (count === 5) { // Show response after 5 seconds
          this.isResponseShown = true;
          this.isClicked = false;
          clearInterval(this.interval); // Clear interval
          
        }
      }, 1000); // Run every 1 second
      this.messageReceived = result;
      console.log('Message received:', this.messageReceived);
      } )
    .catch(error =>{this.error =error});
    console.log(this.messageReceived);
    console.log(this.error);
  }

}