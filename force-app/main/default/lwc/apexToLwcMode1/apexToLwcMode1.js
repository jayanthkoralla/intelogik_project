import { LightningElement ,wire} from 'lwc';
import getAccounts from '@salesforce/apex/ApexToLwcMode1.getAccounts';
export default class ApexToLwcMode1 extends LightningElement {
  @wire(getAccounts) accounts;
}