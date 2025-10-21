import { LightningElement } from 'lwc';

export default class JsToHtml extends LightningElement {

  dataFromJs = "Jayanth Koralla";
  count = 0;
  dataChangeHandler()
    {
      if (this.count%2==0)
      {
        this.dataFromJs = "Tejaswini Koralla";
      }
      else{
        this.dataFromJs = "Jayanth Koralla";
      }
      this.count++;
      console.log(this.count);
    }

}