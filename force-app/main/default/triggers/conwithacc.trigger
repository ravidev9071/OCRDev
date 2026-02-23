trigger conwithacc on Contact (after insert,after update) {
    if(trigger.isInsert||trigger.isUpdate)
    {  
        List<contact> conlist=[select Id,Name,AccountId,Description from contact where Id=:trigger.new]; 
        Set<Id> accid=new Set<Id>();
        for(contact con:conlist)
        {
            if(con.AccountId!=null)
            {
                accid.add(con.AccountId);
            }
            
        }
        system.debug('after set');
        List<Account> acclist=[select Id,Name,Description from account where id=:accid];
        system.debug('after account');
        /* if(acclist.isEmpty())
{
for(contact c1:conlist)
{ if(checkRecursive.runOnce())
{
system.debug('in empty');
c1.Description='';
update c1;
}
}
}*/
        
            for(contact c:conlist)
            {
                if(c.AccountId!=null)
               {
                for(Account acc:acclist)
                { 
                 if(checkRecursive.runOnce()){
                
                 c.Description=acc.description;
                 system.debug('if part');   
                  update c;
              }
                }
               }
             else
             { if(checkRecursive.runOnce())
             {
                 c.Description=' ';
                 system.debug('else part');
                 update c;
             }
             }
            }
            }
        }
        
        
        
        
        /* for(contact c1:finalconlist)
{ if(c1.AccountId!=null)
{ system.debug('testing :::::'+accmap.get(c1.AccountId).description);
c1.Description=accmap.get(c1.AccountId).description;
cc.add(c1);
}   
else
{
c1.Description=''; 
}

}update cc;
*/