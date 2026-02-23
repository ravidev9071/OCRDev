@RestResource(urlMapping='/Accounts/*/contacts')
global class AccountManager {
    @HttpGet
    global static Account getAccount(){
        RestRequest request = RestContext.request;
        String accountId = request.requestURI.substringBetween('Accounts/','/contacts');
        account result =  [SELECT id,Name,(select id,name from contacts) from account WHERE Id = :accountId];
        return result;
     }
}