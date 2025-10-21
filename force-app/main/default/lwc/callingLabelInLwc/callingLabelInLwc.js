import { LightningElement } from 'lwc';

import heading from '@salesforce/label/c.Heading';
import homepage from '@salesforce/label/c.homePage';

export default class CallingLabelInLwc extends LightningElement {
  labels = {
    heading,
    homepage
  }
}