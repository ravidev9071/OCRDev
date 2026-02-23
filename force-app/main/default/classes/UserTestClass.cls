@isTest
public class UserTestClass {
    @isTest
    static void UserMethod(){
        Account ac=new Account(Name='New Account');
        insert ac;
        contact con=new contact();
        con.firstname='conname';
        con.LastName='lastname';
        con.AccountId=ac.id;
        con.MailingStreet='dsfbkdabla';
        con.MailingCity='noida';
        con.MailingState='UP';
        con.MailingPostalCode='243724';
        con.MailingCountry='India';
        con.Email='ravi907171@gmail.com';
        con.MobilePhone='9719901028';
        con.OtherStreet='qewrte';
        con.OtherCity='Ghaziabad';
        con.OtherCountry='India';
        con.OtherState='Mp';
        con.OtherPostalCode='202524';
        con.OtherPhone='456321';
        
        insert con;
        
        System.Test.startTest();
        System.Test.setMock(HttpCalloutMock.class, new usermock());
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://2102-2402-8100-258b-c51c-bc9a-5624-12de-9681.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/customers');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        String result=response.getBody();
        system.debug(result);
        
        String expected='{"Name": "Mock Callout","id":"45"}';
        System.assertEquals(expected,result,'Mismatch');
        String status=response.getStatus();
        string statusexpected='Created';
        Integer statuscode=response.getStatusCode();
        Integer expectedcode=201;
        System.assertEquals(statusexpected,status,'Mismatch'); 
        System.assertEquals(expectedcode,statuscode,'Mismatch');
        System.Test.stopTest();
        
    }
    @isTest
    static void UpdateUserData(){
        
        Account ac=new Account(Name='mps');
        insert ac;
        contact con =new contact(lastname='xyz',AccountId=ac.id,firstname='first',email='email@gmail.com',MailingStreet='kfhalfa',
                                 MailingState='Mp',MailingPostalCode='45511',MailingCity='Dehli',MailingCountry='india',MobilePhone='7953975');
        insert con;
        con.lastname='xyz update';
        update con;
        System.Test.startTest();
        System.Test.setMock(HttpCalloutMock.class, new usermockupdate());
        Integer CustomerId=4;
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://2102-2402-8100-258b-c51c-bc9a-5624-12de-9681.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/customers/'+CustomerId);
        request.setMethod('PUT');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        String result=response.getBody();
        system.debug('<<<>>>>>>>>>>'+result);
        
        String expected ='{"Name": "update","id":"4"}';
        System.assertEquals(expected,result,'Mismatch');      
        String status=response.getStatus();
        string statusexpected='OK';
        Integer statuscode=response.getStatusCode();
        Integer expectedcode=200;
        System.assertEquals(statusexpected,status,'Mismatch'); 
        System.assertEquals(expectedcode,statuscode,'Mismatch');
        System.Test.stopTest();
        
    }
    @isTest
    static void checkboxtrue(){
        Account ac=new Account(Name='New Account');
        insert ac;
        
        contact con=new contact(lastname='lastname');
        con.AccountId=ac.id;
        insert con;
        
        con.lastname='update';
        con.Api_Record__c=true;
        update con;
        
        contact conrecord=[select id,Api_Record__c from contact where id=:con.id];
        Boolean expected=false;
        System.assertEquals(expected,conrecord.Api_Record__c,'Mismatch');
    }
}