@isTest
public class AccountProcessorTest {
    @IsTest
  private static void testSendSms() {
        Account ac=new Account(Name='testaccount');
        insert ac;
        contact con=new contact(lastname='testcontact',accountid=ac.Id);
        insert con;
        set<id> acid=new set<id>();
        acid.add(ac.Id);
        
      System.Test.startTest();
            AccountProcessor.countContacts(acid);
         System.Test.stopTest();
        
    }
}