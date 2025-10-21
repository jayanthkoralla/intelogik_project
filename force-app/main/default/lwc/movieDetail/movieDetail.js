import { LightningElement,wire } from 'lwc';
import { subscribe, MessageContext } from 'lightning/messageService';
import movieDataChannel from '@salesforce/messageChannel/movieDataChannel__c';
export default class MovieDetail extends LightningElement {
    movieDetails = null; // Holds the movie data
    subscription = null; // To store the subscription
    movieDetailsNotNull = false;

    @wire(MessageContext)
    messageContext;

    connectedCallback() {
        // Register the subscription when the component is added to the DOM
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                movieDataChannel,
                (message) => this.handleMovieData(message)
            );
        }
    }

     handleMovieData(message) {
        // Update the movieDetails with the published message
        this.movieDetails = message.movieData;
        if(this.movieDetails){
            this.movieDetailsNotNull = true;
        }
        console.log('Received new movie data:', this.movieDetails);
    }
}