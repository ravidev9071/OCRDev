@isTest
private class conwithacctestcls {
    
    static testMethod void insertNewUser()
    {
        Account ac=new Account(Name='TestAcc',description='xyz');
        insert ac;
        contact con=new contact(lastname='ravi',count__c=1,AccountId=ac.id);
        insert con;
        list<contact> conlist=[select lastname,description from contact where id=:con.id];
        system.debug('conlist::::::::::::::::::::::::::::'+conlist);
        for(contact c:conlist)
        {
            system.debug('conra::::::::::::::::::'+c.Description);
            
            System.assertEquals(c.description,'xyz');
            
        }
    }
    static testmethod void use(){
       
        contact con=new contact(lastname='ravi',count__c=1,description='');
        insert con;
        list<contact> conlist=[select lastname,description from contact where id=:con.id];
        system.debug('conlist::::::::::::::::::::::::::::'+conlist);
        for(contact c:conlist)
        {
            
            System.assertEquals(c.description,'');
            
        }
        
    }
    
    
}