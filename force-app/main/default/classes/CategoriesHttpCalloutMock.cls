@isTest
global class CategoriesHttpCalloutMock implements HttpCalloutMock{
global HTTPResponse respond(HTTPRequest request) {
       system.debug(request);
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json;charset=UTF-8');
        response.setBody('{"id":41,"name":"HondaNew","slug":"hondanew","parent":0}');
        response.setStatusCode(201);
        response.setStatus('Created');
        return response;
    }
}