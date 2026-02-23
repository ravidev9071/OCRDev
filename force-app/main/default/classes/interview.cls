public class interview {
    public static void Test(){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://catfact.ninja/fact');
        //request.setHeader('id', String.valueof(id)); -- cannot be used in this challenge :)
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        system.debug('response: ' + response.getBody());
        //Map<String,Object> map_results = (Map<String,Object>) 
        Map<String, Object> r = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        
        System.debug(r);
        
    }
}