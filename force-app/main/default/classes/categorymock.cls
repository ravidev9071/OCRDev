global class categorymock implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
       HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody('{"id":"5"}');
        res.setStatusCode(200);
        return res;
    }
}