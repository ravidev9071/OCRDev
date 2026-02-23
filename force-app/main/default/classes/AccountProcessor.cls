public class AccountProcessor {
    @future
    public static void countContacts(set<id> id)
    {
        list<account> acclist=[select id,Number_Of_Contacts__c,(select id  from contacts) from account where id =:id];
        for(account ac:acclist)
        { list<contact> conlist=ac.contacts;
            ac.Number_Of_Contacts__c=conlist.size();
           
        }
        update acclist;
        
    }
}