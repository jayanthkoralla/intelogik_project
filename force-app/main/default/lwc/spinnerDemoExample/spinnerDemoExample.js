import { LightningElement, track } from 'lwc';
import fetchDataFromApex from '@salesforce/apex/SpinnerDemoExample.getData';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';

export default class SpinnerDemoExample extends LightningElement {
    @track isLoading = false;
    @track result;

    handleFetch() {
        this.isLoading = true; // Show spinner

        fetchDataFromApex()
            .then(data => {
                this.result = data;
                const event = new ShowToastEvent(
                  { message : "Thanks for waiting !!! Please check the result",
                    variant : "success"

                  }
                );
                this.dispatchEvent(event);
            })
            .catch(error => {
                this.result = 'Error occurred: ' + JSON.stringify(error);
            })
            .finally(() => {
                this.isLoading = false; // Hide spinner
            });
    }
}