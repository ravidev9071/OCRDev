@RestResource(urlMapping='/Account/*')
global with sharing class MyRestResource {
    @HttpGet
    global static List<Account> doGet() {
        // RestRequest req = RestContext.request;
        // RestResponse res = RestContext.response;
        // String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        
        //contact result = [SELECT Id, Name ,Email,MobilePhone FROM contact WHERE Id = :accountId];
        list<Account> acclist=[select Name from account ORDER BY LastModifiedDate ASC];
        return acclist;
    }
    @HttpPost
    global static Id createAccount(String ContactName){
        
        contact con=new contact();
        con.lastname=ContactName;
        insert con;
        return con.Id;
        
    }
    @HttpDelete
    global static void deletecontact(){
        RestRequest request = RestContext.request;
        String contactid = request.requestURI.substring(
            request.requestURI.lastIndexOf('/')+1);
        contact con=[select id from contact where id=:contactid];
        delete con; 
        
    }
    
    
    
}