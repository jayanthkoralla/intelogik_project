import { LightningElement } from 'lwc';

export default class TimerDemonstration extends LightningElement {
  seconds = 0;
  instanceId;
  startTimer = true;
  continueTimer = false;
  stopTimer = false;
  startHandler()
  {
    this.startTimer = false; 
    this.instanceId = setInterval(() => {
      this.seconds = this.seconds + 1;
    }, 10);
    if(this.seconds != 0){
      continueTimer = false;
      
    }
    this.stopTimer = true;
  }  
  stopHandler(){
    this.continueTimer = true;
    this.stopTimer = false;
    clearInterval(this.instanceId);
  }
  resetHandler(){
    if (this.seconds != 0){
    this.startTimer = false; 
    this.continueTimer = false;
    this.stopTimer = true;
    }
    else{
      this.startTimer = true; 
    }
    this.seconds = 0;
  }

}