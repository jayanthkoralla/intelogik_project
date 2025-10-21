import { LightningElement, api } from 'lwc';
import getContacts from '@salesforce/apex/ReceiveContactsFromAccountRecord.getContacts';

export default class AddMultipleContacts extends LightningElement {
    @api
    recordId;
    contactsToAdd = [{ id: 0, label: "Contact Name", value: "",email:"" }];
    count = 0;

    contactInputHandler(event) {
        console.log("Coming here 1111111111");
        var index = event.target.dataset.id;
        console.log("indexxxxxxxxxxxxxxxxxxxxxx" + index);
        this.contactsToAdd[index].value = event.target.value;
        console.log("Updated Contacts:", JSON.stringify(this.contactsToAdd));
    }
    emailInputHandler(event) {
        console.log("Coming here 1111111111aaaaaaaaa");
        var index = event.target.dataset.id;
        console.log("indexxxxxxxxxxxxxxxxxxxxxx" + index);
        this.contactsToAdd[index].email = event.target.value;
        console.log("Updated Contacts Email:", JSON.stringify(this.contactsToAdd));
    }

    addAnotherContactHandler() {
        console.log("Coming here 33333333333");

        this.count++;  // Increment count before adding a new contact
        this.generateNewInput();
        console.log("New contact added:", JSON.stringify(this.contactsToAdd));
    }

    generateNewInput() {
        console.log("comping here");
        this.contactsToAdd = [
            ...this.contactsToAdd,
            { id: this.count, label: "Contact Name", value: "" ,email:""} // use updated count for unique id
        ];
        console.log("comping here222222");
    }

    saveContactHandler() {
        console.log(JSON.stringify(this.contactsToAdd));
        getContacts({ contacts: this.contactsToAdd ,recordId:this.recordId})
            .then(result => {
                console.log('Contacts saved successfully');
                // Handle success (optional: show success message or refresh UI)
            })
            .catch(error => {
                console.error('Error saving contacts:', error);
                // Handle error (optional: show error message)
            });
    }
}