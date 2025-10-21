import { LightningElement } from 'lwc';
import getJobDetails from '@salesforce/apex/PaginationDemo.getJobDetails';
export default class PaginationLearning extends LightningElement {
    accountDetails = [];;
    errorDetails;
    offSet = 0;
    limit = 5;
    isClicked = false;
    isPreviousNeeded = false;
    isNextNeeded = true;
    isDisabled = false;
    columns = [
    { label: 'Name', fieldName: 'Name' },
    
    ];
    
    
    getDataHandler(){
            
        console.log("isclicked - "+this.isClicked);
        this.isClicked = true;
        if(this.offSet>0){
            this.isPreviousNeeded = true;
        }
        console.log("isclicked - "+this.isClicked);
        getJobDetails({limitReceived : this.limit,offSetReceived :this.offSet}).then(result => {
            console.log("contol here");
            this.accountDetails = result;
            console.log(this.accountDetails);
            console.log(this.accountDetails.length<this.limit);
            if(this.accountDetails.length<this.limit){
                this.isNextNeeded = false ;
                
            }
        }).error(error =>{
            this.errorDetails = error;
        })
        

    }
    getNextDataHandler(){
        this.offSet = this.offSet + this.limit;
        console.log("control in getNextDataHandler ++ Offset and limit values " + this.offSet + this.limit);
        
       
        this.getDataHandler();
        
    }
    getPreviousDataHandler(){
        this.offSet = this.offSet - this.limit;
         if(this.offSet<=0){
            this.isPreviousNeeded = false;
        }
        if(this.accountDetails.length<this.limit){
                this.isNextNeeded = true ;
                
            }
        this.getDataHandler();
    }
}