@isTest()
public class AccountManagerTest {
    @isTest()
    public static void test()
    {
        Account ac=new Account(Name='abc');
        insert ac;
        Contact con=new Contact(LastName='kumar',AccountId=ac.id);
        insert con;
        Id recId=ac.id;
        RestRequest request = new RestRequest();
        request.requestURI='https://ravi9071-dev-ed.lightning.force.com/services/apexrest/Accounts/'+recId+'/contacts';
        request.httpMethod='GET';
        RestContext.request=request;
        account acc=AccountManager.getAccount();
        
        
    }
}