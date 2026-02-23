public class MapTestNew {

    public static void Test()
    {
        list<Account> acc=[select Id , Name from Account];
        
        Set<Id> id=new Set<Id>();
        for(Account ac:acc)
        {
            id.add(ac.id);
        }
        system.debug('id::'+id);
    }
    
}