import { LightningElement } from 'lwc';
import returnDifferentData from '@salesforce/apex/usingWrapperPracticeClass.returnDifferentData'
export default class WrapperPracticeLwc extends LightningElement {
    response;
    error;
    dataSenderHandler(){
        returnDifferentData({name : "Jayanth", queueId : 1234 , statusCheck : true}).then(
            result => {this.response = result;
            console.log(JSON.stringify(this.response)+"--------------------------");
            }
        ).catch(error => {this.error = error});
        
    }
}