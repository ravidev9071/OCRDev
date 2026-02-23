@isTest
public class checkdatabase {

    @isTest static void add()
    {
       Account ac=new Account(Name='abs');
        insert ac;
        
        ac=[select id,name from account where id=:ac.Id];
        system.debug('ac::'+ac);
        
    }

}