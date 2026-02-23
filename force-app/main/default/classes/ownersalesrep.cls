public class ownersalesrep {
    public static void sales(List<Account> acc)
    {
        List<Account> ac=new List<Account>();
        System.debug('acc::::--'+acc);
        user u=[select id,name from user where name='ravi kumar'];
        List<Account> acc1 =[select Name from account where name ='test'];
        System.debug('acc1::::--'+acc1);
        System.debug('u::::--'+u);
        
        for(account a :acc1)
        {
            
            a.Sales_Rep__c=u.name;
            ac.add(a);
            
        }
        update ac; 
        System.debug('ac::::--'+ac);
        
        
    }
}