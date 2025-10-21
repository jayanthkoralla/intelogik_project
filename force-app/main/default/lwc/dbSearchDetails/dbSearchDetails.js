import { LightningElement,wire } from 'lwc';
import getTableNames from '@salesforce/apex/getDataFromDatabase.getTableNames';
import getFieldNames from '@salesforce/apex/getDataFromDatabase.getFieldNames';

export default class DbSearchDetails extends LightningElement {
  tableNameSelected = "";
  operatorSelected = "";
  fieldNameSelected = "";
  objectNames=[];
  fieldNames=[];
  operators = [ {label:" Equal To = ",value:"equals"},
                {label:" Not Equal To != ",value:"notEquals"},
                {label:" Greater Than Or Equal To >= ",value:"greaterThanOrEquals"},
                {label:" Less Than Or Equal To <= ",value:"lessThanOrEquals"},
                {label:" Greater Than > ",value:"greaterThan"},
                {label:" Less Than <=> ",value:"lessThan"}];
  @wire(getTableNames)
  wiredTables({ error, data }) {
      if (data) {
          this.objectNames = data.map(obj => ({ label: obj, value: obj }));
      } else if (error) {
          console.error('Error fetching table names:', error);
      }
  }

  getFieldNamesFromApex(){
    console.log('coming inside method');
    getFieldNames({ objectName: this.tableNameSelected })
    .then((data) => {
        this.fieldNames = data.map(obj => ({ label: obj, value: obj })); // Save the data returned by Apex
        console.log('Field Names:', this.fieldNames);
    })
    .catch((error) => {
        console.error('Error fetching field names:', error);
    });
  }
  handleTableName(event){
    this.tableNameSelected = event.target.value;  
    console.log('getFieldNamesFromApex');
    this.getFieldNamesFromApex();
  }

  handleOperator(event){
    this.operatorSelected = event.target.value
  }
  handleFieldName(event){
    this.fieldNameSelected = event.target.value;
  }
}