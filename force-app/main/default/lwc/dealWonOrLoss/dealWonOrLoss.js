import { LightningElement } from 'lwc';

export default class DealWonOrLoss extends LightningElement {
  isClicked = false;
  showDealWon = false;
  dealWonHandler(event){
    this.showDealWon = true;
    this.isClicked = true;
  }
  dealLossHandler(event){
    this.showDealWon = false;
    this.isClicked = true;
  }
  resetHandler(event){
    this.isClicked = false;
  }
}