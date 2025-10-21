import { LightningElement } from 'lwc';

export default class RateOfInterestCalculator extends LightningElement {
  amount;
  years;
  interest;
  calculatedInterest;
  sendAmountHandler(event){
    this.amount = parseInt(event.target.value);
  }
  sendYearsHandler(event){
    this.years = parseInt(event.target.value);
  }
  sendRoiHandler(event){
    this.interest = parseInt(event.target.value);
  }
  getInterest(){
    this.calculatedInterest = 
    "Interest for entered data is: " + (this.amount * (this.interest / 100) * this.years);
  }
}