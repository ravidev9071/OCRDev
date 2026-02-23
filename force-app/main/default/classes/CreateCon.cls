public class CreateCon {
    public static void CreateAcc(List<Account> acclist){
        System.debug('acc::::'+acclist);
        for(Account acc:acclist){
            for(Integer i=0;i<acc.Employee__c;i++){
                contact con=new contact();
                con.LastName='Contact Test '+i;
                con.AccountId=acc.id;
                insert con;
            }
        } 
    }
    public static void updatecon(List<Account> uplist){
        List<Contact> conlist=new List<Contact>();
        List<Contact> delist=new List<Contact>();
        for(Account acc:uplist){
            Account oldAccount =(Account)Trigger.oldMap.get(acc.ID);            
            Decimal old=oldAccount.Employee__c;
            // System.debug('oldMap:::'+a);
            // System.debug('New emp:::'+acc.Employee__c);
            if(old<=acc.Employee__c){
                for(Decimal i=old;i<acc.Employee__c;i++){
                    contact con=new contact();
                    con.LastName='Contact Test '+i;
                    con.AccountId=acc.id;
                    conlist.add(con);
                }
                insert conlist;
            }
            else{
                
                }
                
            }
        }
    }