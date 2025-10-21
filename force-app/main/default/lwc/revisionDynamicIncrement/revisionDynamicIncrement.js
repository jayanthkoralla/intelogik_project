import { LightningElement,wire} from 'lwc';
import getEmployeesList from '@salesforce/apex/getEmployeesFromApex.getEmployeesList';

export default class RevisionDynamicIncrement extends LightningElement {
  employeesList = [];
  employeeSelected = "";
  numberOfskills = 0;
  skills=[];
  skillsToStore=[];
  @wire(getEmployeesList)
  dataFromApex({data,error}){
    if(data){
      this.employeesList = data.map(emp=>({label:emp.Name, value:emp.Id}));
      console.log(this.employeesList);
      console.log(data);
    }
    if (error){
      console.log(error);
    }
  }

  employeeHandler(event){
    this.employeeSelected = event.target.value;
    console.log(this.employeeSelected);
  }

  addSkillHandler(){
      this.numberOfskills = this.numberOfskills+1;
      this.skills = [...this.skills,"skill"+this.numberOfskills]
      console.log(this.numberOfskills);
      console.log(JSON.stringify(this.skills));
      console.log("final data is "+JSON.stringify(this.skillsToStore));
  }

  skillSaveHandler(event){
    this.skillsToStore = [...this.skillsToStore,event.target.value];    
  }
}