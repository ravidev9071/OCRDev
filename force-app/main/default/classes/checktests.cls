//rollup parent on child
@isTest
public class checktests {
    static testMethod void insertNewUser()
    {
        Account ac=new Account(Name='Test');
        insert ac;
        contact c=new contact(lastname='ravi',count__c=5,AccountId=ac.id);
        insert c;
        
        //System.assertEquals(a.Rollup_Sammary__c,5);

        list<Account> acclist=[select Id,name,Rollup_Sammary__c from account where id=:ac.id];
        for(account a:acclist)
        {
            System.assertEquals(a.Rollup_Sammary__c,5);
        }
        
        list<contact> conupdate=[select Name,count__c from contact where Accountid=:ac.id];
        for(contact con:conupdate)
        {
            con.count__c=6;
            update con;
        }
                system.debug('testing1::'+conupdate);

        list<Account> acclist1=[select Id,name,Rollup_Sammary__c from account where id=:ac.id];
        for(account a:acclist1)
        {
            System.assertEquals(a.Rollup_Sammary__c,6);
        }
        contact c1=new contact(lastname='r',count__c=8,AccountId=ac.id);
        insert c1;
        list<Account> acclist2=[select Id,name,Rollup_Sammary__c from account where id=:ac.id];
        for(account a:acclist2)
        {
            System.assertEquals(a.Rollup_Sammary__c,14);
        }
        list<contact> conupdate1=[select Name,count__c from contact where Accountid=:ac.id];
        for(contact con:conupdate1)
        {
            con.count__c=1;
            update con;
        }
        system.debug('testing::'+conupdate1);
        
        delete c1;
    }
}