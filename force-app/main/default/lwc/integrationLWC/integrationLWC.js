import { LightningElement } from 'lwc';
import getUsersFromExternalSystem from '@salesforce/apex/CallingReqres.getUsersFromExternalSystem';
export default class IntegrationLWC extends LightningElement {
    dataReceived;
    receiveDataFromApex(){
        console.log('Called js method');
        getUsersFromExternalSystem().then(result => 
                                            {
                                                this.dataReceived = result;
                                            console.log(this.dataReceived); 
                                        }
                                    );
        
    }

}