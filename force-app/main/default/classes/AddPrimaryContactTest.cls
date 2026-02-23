@isTest
public class AddPrimaryContactTest {
    @isTest
    public static void TestAccount(){
        List<Account> acclist=new List<Account>();
        for(Integer i=0;i<=50;i++){
            Account ac=new Account();
            ac.Name='Test'+i;
            ac.billingState='Ny';
            acclist.add(ac);
        }
        for(Integer j=0;j<=50;j++){
            Account ac=new Account();
            ac.Name='Test'+j;
            ac.billingState='CA';
            acclist.add(ac);
        }
        insert acclist;
        contact con=new contact();
        con.LastName='dd';
        insert con;
        
        String ca='CA';
        AddPrimaryContact aaa=new AddPrimaryContact(con,ca);
        System.Test.startTest();
        System.enqueueJob(aaa);
        System.Test.stopTest();
        
    }
    
    
}