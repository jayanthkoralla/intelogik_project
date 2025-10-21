import { LightningElement,wire,api } from 'lwc';
import { publish, MessageContext } from 'lightning/messageService';
import movieDataChannel from '@salesforce/messageChannel/movieDataChannel__c';
const DELAY = 600;
export default class MovieSearch extends LightningElement {
    types = [{label:"None",value:""},
        {label:"Movie",value:"movie"},
    {label:"Series",value:"series"},
    {label:"Episode",value:"episode"}];
    movieType = "";
    movieName = "";
    pageNumber = "1";
    loading=false;
    delayTimeout;
    searchResult = [];
    @api
    movieDataReceived;
    @wire(MessageContext)
    messageContext;
    handleChange(event){
        let {name, value} = event.target;
        this.loading=true;
        if(name === "type"){
            this.movieType = event.target.value;
        }
        if(name === "movieName"){            
            this.movieName = event.target.value;
            if(event.target.value === "")
            {            
            this.searchResult = [];
            }
        }

        if(name === "pageNumber"){
            this.pageNumber = event.target.value;
        }

        //debouncing
        clearTimeout(this.delayTimeout);
        this.delayTimeout = setTimeout(() => {
            this.searchMovie();
            },DELAY);
    }

    async searchMovie(){        
        const url= `https://www.omdbapi.com/?s=${this.movieName}&type=${this.movieType}&page=${this.pageNumber}&apikey=9e16d1ce`;
        const res = await fetch(url);
        const data = await res.json();
        console.log("movie search output",data);
        this.loading=false;
        if(data.Response === "True"){
            this.searchResult = data.Search;
        }
    }

    receiveMovieDataHandler(event){
        console.log("event inside receiveMovieDataHandler");
        this.movieDataReceived = event.detail.movieDetail;
        console.log(JSON.stringify(this.movieDataReceived));
        const payload = { movieData: this.movieDataReceived };
        console.log(payload);
        publish(this.messageContext,movieDataChannel,payload);
    }
}