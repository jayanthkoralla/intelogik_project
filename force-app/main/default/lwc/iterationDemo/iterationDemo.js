import { LightningElement } from 'lwc';

export default class IterationDemo extends LightningElement {
  arrayData;
  getDataHandler(){
    this.arrayData=[
      {
      "name":"John",
      "age":30,
      "city":"New York"
    },
    {
      "name":"Lincon",
      "age":20,
      "city":"India"
    },
      {
        "name":"Steve",
        "age":40,
        "city":"California"
      }
    ]
  }
}