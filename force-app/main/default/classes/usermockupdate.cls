global class usermockupdate implements HttpCalloutMock {
 global HTTPResponse respond(HTTPRequest req) {
     HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json;charset=UTF-8');
        response.setBody('{"Name": "update","id":"4"}');
        response.setStatusCode(200);
        response.setStatus('OK');
        return response;
    }
}