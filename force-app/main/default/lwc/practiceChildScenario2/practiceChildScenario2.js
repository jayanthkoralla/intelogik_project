import { LightningElement,api } from 'lwc';
export default class PracticeChildScenario2 extends LightningElement {
    @api message;
    callEventMethod(){
        console.log("controle is here 1");
        const event = new CustomEvent('sendmessage',{
        detail:{
            message:'This Message written in child JS'
        }
        });
        console.log("controle is here 2");
        this.dispatchEvent(event);
    }

}