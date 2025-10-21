public class CallingReqres {
    @AuraEnabled 
    //@future(callout=true)
    //public static void  getUsersFromExternalSystem(){
    public static String  getUsersFromExternalSystem(){
        
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        
        request.setEndPoint('https://reqres.in/api/users');
        request.setHeader('Content-Type','application/json');
        request.setHeader('x-api-key','reqres-free-v1');
        request.setMethod('POST');
        request.setBody('{"name": "Jayanth","job": "leader"}');
        
        HttpResponse response = new HttpResponse();
        response = http.send(request);
        system.debug(response.getBody());
        system.debug(response.getStatusCode());
        return response.getBody();
		// Map<String,Object> result = (Map<String,Object>)JSON.deserializeUntyped(response.getBody());
        // String sms_id = (String) result.get('id');
        
        // Pg_Payment__c payment = new Pg_Payment__c();
        // payment.Id = 'a0CdM00000KMnlNUAT';
        // payment.sms_status__c = sms_id;
        // update payment;
        
    }
}