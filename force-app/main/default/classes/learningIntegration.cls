public class learningIntegration {
	
    @future(callout=true)
	public static void sendSms(){
	HttpRequest req = new HttpRequest();
	HttpResponse res = new HttpResponse();
	Http http = new Http();

 		String name = 'Jayanth';
        String frameUrl = 'https://google.com/' + name;
        req.setEndpoint(frameUrl);
        req.setMethod('GET');
	system.debug('control here1');
	Try{
        system.debug('control here2');
		res = Http.send(req);
        system.debug('control here22');
		System.debug ('Response from Req = ' + res.getBody());
	}
	
	Catch(exception e){
        system.debug('control here3');
		System.debug ('Error from Req = ' + e.getMessage());
	}
}

}