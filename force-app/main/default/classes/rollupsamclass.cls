public class rollupsamclass {
    public static void roll(List<contact> conlist){
        system.debug('insert');
        for(contact con:conlist)
        {   
            if(con.AccountId!=null)
            { 
                for(account acc:[select id,name,(SELECT id FROM Contacts),Rollup_Sammary__c from account where id=:con.AccountId])
                {
                    if(acc.contacts.size()==0)
                    {
                        acc.Rollup_Sammary__c=con.count__c; 
                        system.debug('if::'+acc.contacts.size());
                        update acc;
                    }
                    else if(acc.contacts.size()!=0){
                        //           Decimal aaa=con.count__c-a.count__c;
                        //10=10+5;
                        acc.Rollup_Sammary__c=acc.Rollup_Sammary__c+con.count__c; 
                        //system.debug('else::'+acc.contacts.size()+'acc.Rollup_Sammary__c'+acc.Rollup_Sammary__c);
                        update acc;
                        
                    }
                }
                
            }
        }
        
        
        
        
        
    }
    public static void up(list<contact> conlist)
    {  system.debug('update');
     for(contact con:conlist)
     {   sobject c=trigger.oldMap.get(con.Id);
      contact a=(contact)c;
      
      
      if(con.AccountId!=null)
      { 
          for(account acc:[select id,name,(SELECT id FROM Contacts),Rollup_Sammary__c from account where id=:con.AccountId])
          {
              if(acc.contacts.size()==0)
              {
                  acc.Rollup_Sammary__c=con.count__c; 
                  system.debug('if::'+acc.contacts.size());
                  update acc;
              }
              else if(acc.contacts.size()!=0){
                  if(a.count__c<con.count__c)
                  {
                      Decimal aaa=acc.Rollup_Sammary__c-a.count__c;
                      Decimal y=aaa+con.count__c;
                      //10=10+5;
                      acc.Rollup_Sammary__c=y; 
                      update acc;
                  }
                  else
                  {
                      Decimal x1=a.count__c-con.count__c;
                      Decimal y1=acc.Rollup_Sammary__c-x1;
                      acc.Rollup_Sammary__c=y1; 
                      update acc;                         
                  }
                  
              }
          }
          
      }
     }
     
     
     
     
    }
    public static void condel(list<contact> conlist)
    { list<contact> conset=new list<contact>();
     for(contact del:conlist)
     { for(account acc:[select id,name,(SELECT id FROM Contacts),Rollup_Sammary__c from account where id=:del.AccountId])
     {
         Decimal x3=del.count__c;
        acc.Rollup_Sammary__c=acc.Rollup_Sammary__c-x3;
         update acc;
         //conset.add(del);
     }
      
     }
    // delete conset;
    }
}