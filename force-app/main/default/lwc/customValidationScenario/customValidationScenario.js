import { LightningElement } from 'lwc';

export default class CustomValidationScenario extends LightningElement {
  submitHandler(){
    let nameComp = this.template.querySelector(".name");
    let dateComp = this.template.querySelector(".date");

    let nameValue = nameComp.value;
    let dateValue = dateComp.value;

    if(!nameValue){
      nameComp.setCustomValidity("Name is required");
    }
    else {
      // Clear custom validity if the condition is no longer true
      nameComp.setCustomValidity("");
      nameComp.reportValidity()
      nameComp.value = '';
    }
    
    nameComp.reportValidity();

    if(!dateValue){
      dateComp.setCustomValidity("Date is required");
    }
    else {
      // Clear custom validity if the condition is no longer true
      dateComp.setCustomValidity("");
      dateComp.reportValidity()
      dateComp.value = ''; // Clear the input only if valid    
    }
    dateComp.reportValidity();
  }
}