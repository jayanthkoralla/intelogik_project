public class CallMovieDetailApi {
    public static void callApi(){
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setMethod('GET');
        req.setEndpoint('https://www.omdbapi.com/?s=Batman&page=2&apikey=9e16d1ce');
        res = http.send(req);
        System.debug(res);
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        System.debug(responseMap.get('Search'));
		List<Object> searchResults = (List<Object>) responseMap.get('Search');
        for(Object item : searchResults){
              Map<String, Object> movieDetails = (Map<String, Object>) item;
            System.debug(movieDetails);
        }
        
    }
}