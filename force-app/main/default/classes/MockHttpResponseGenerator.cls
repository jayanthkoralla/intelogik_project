public class MockHttpResponseGenerator implements HttpCalloutMock{
	    public HTTPResponse respond(HTTPRequest req) {
            HttpResponse res = new HttpResponse();
            res.setBody('{"id": 1, "name": "Jayanth", "job": "leader"}');
            res.setStatusCode(200);
            return res;
        } 
}