import { LightningElement } from 'lwc';
import getAccountRecords from '@salesforce/apex/AccountController.getAccountRecords';

export default class ClientSidePagination extends LightningElement {
  accountList = [];
  errors;
  limit = 10;
  startIndex = 0;
  endIndex = 10;
  limit = 10;
  accountsToShow = [];
  noOfPages;
  noOfPagesShown = 1;
  notLastPage = true;
  nextClickHandler(){
    this.startIndex = this.startIndex + this.limit;
    this.endIndex = this.startIndex + this.limit;
    this.modifyAccountListToShow();
  }
  previousClickHandler(){
    this.startIndex = this.startIndex - this.limit;
    this.endIndex = this.startIndex + this.limit;
    this.modifyAccountListToShow();
  }

  connectedCallback() {
    this.fetchAccountRecords();    
  }
  modifyAccountListToShow(){
    this.accountsToShow = this.accountList.slice(this.startIndex, this.endIndex);
    console.log(this.accountsToShow);
    
    if(this.noOfPages == this.noOfPagesShown  ){
      this.notLastPage=false;
    }
    else{
      this.noOfPagesShown = this.noOfPagesShown + 1;
    }
  }

  fetchAccountRecords(){
    getAccountRecords().then(
      result=> {this.accountList = result;
        console.log('In Pagination client lwc');
        console.log(this.accountList.length);
        this.noOfPages = Math.ceil((this.accountList.length)/this.limit);
        this.modifyAccountListToShow();
      }
    ).catch(error=>{this.errors=error;})
  }
}