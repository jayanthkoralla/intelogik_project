import { LightningElement } from 'lwc';
import image from '@salesforce/resourceUrl/sampleImage'

export default class StaticResourceDemo extends LightningElement {
  sampleImage = image;
}