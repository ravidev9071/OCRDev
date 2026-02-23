trigger testtrigger on Account (before insert) {

    for(Account acc : trigger.new)
    {
       list<account> ac= [select name from account where name=:acc.Name];
        
        if(ac.size()>0)
        {
               acc.Name.addError('Account with name is existing'); 

            
        }
        
    }
    
    
    
}