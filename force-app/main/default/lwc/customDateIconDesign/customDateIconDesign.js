import { LightningElement } from 'lwc';
export default class CustomDateIconDesign extends LightningElement {
    selectedDate;

    handleDateChange(event) {
        this.selectedDate = event.target.value;
    }

    openDatePicker() {
        this.template.querySelector('.custom-date-input').showPicker();
    }
}