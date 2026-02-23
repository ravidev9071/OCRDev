public class HttpCalloutExampleClass {
// Pass in the endpoint to be used using the string url
public static void getCalloutResponseContents() {
// Instantiate a new http object
Http ht = new Http();
/* Instantiate a new HTTP request, specify the method (GET) as well as the endpoint */
HttpRequest req = new HttpRequest();
req.setEndpoint('https://api.github.com/users/omniphx');
req.setMethod('GET');
// Send the request, and return a response
HttpResponse res = ht.send(req);
    
 System.debug('ravi kumar::'+res.getBody());
}
}