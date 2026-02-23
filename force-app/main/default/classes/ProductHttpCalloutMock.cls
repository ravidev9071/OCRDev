@isTest
global class ProductHttpCalloutMock implements HttpCalloutMock{
    global HTTPResponse respond(HTTPRequest request) {
       system.debug(request);
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json;charset=UTF-8');
        response.setBody('{"Name": "Mock Callout","id":"45"}');
        response.setStatusCode(201);
        response.setStatus('Created');
        return response;
    }
}