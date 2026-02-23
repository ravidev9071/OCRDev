@RestResource(urlMapping='/v1/getAccounts/*')
global with sharing class FetchAccount {
    @HttpGet
    global static list<account> fetchAccount(){
        RestRequest req = RestContext.request;
        RestResponse res = Restcontext.response;
        List<account> listAccount =[Select Id , Name,Type from Account limit 5];
        return listAccount ;
    }
}