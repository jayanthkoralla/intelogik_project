import { LightningElement,api } from 'lwc';
export default class MovieTile extends LightningElement {
    @api movie;
    imageClickHandler(){
        console.log("imageClickHandler");
        const sendMovieData = new CustomEvent("sendmoviedata", {
                                            detail: { movieDetail: this.movie }
                                        });
        this.dispatchEvent(sendMovieData);
        console.log("end of imge click");
    }

}