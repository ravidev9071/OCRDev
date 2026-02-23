public class myreal {
    
    public static void add(List<account> acc)
    { 
        for(account a:acc)
        {
            for(integer i=0;i<a.NumberOfEmployees;i++)
            {
             contact con=new contact();
             con.LastName=a.Name +' '+(i+1);
             con.AccountId=a.id;
             insert con;
            }
        }
       
    }
    public static void update1(list<Account> acc1)
    {  
        map<id,account> map1=new map<id,account>([select id,NumberOfEmployees, (select id, lastname from contacts) from account where id =:acc1]);
        map<id,account> map2=new map<id,account>([select id,Name,NumberOfEmployees from account where id =:trigger.old]);
        system.debug('map2::::::'+map2);
                  // system.debug('old1::::::'+old1);


        for(account a : acc1)
       {   
           system.debug('New Name::::'+a.Name);
           system.debug('New employee info::::'+a.NumberOfEmployees);
           system.debug('old Name ::::::'+map2.get(a.id).Name);
           system.debug('old employee info::::::'+map2.get(a.id).NumberOfEmployees);
           system.debug('isexcuteing'+Trigger.IsExecuting);
         //  system.debug(trigger.oldMap.get(a.Id).NumberOfEmployees);
          // map1.get(a.id).contacts.size();
        // system.debug('contact size::::'+map1.get(a.id).contacts.size());

          //system.debug(map1.get(a.Id).NumberOfEmployees);
           Account id=(account)trigger.oldMap.get(a.Id);
           integer old=id.NumberOfEmployees;
                    

           if(old<a.NumberOfEmployees)
           {
            for(integer i=old;i<a.NumberOfEmployees;i++)
             {
               contact con=new contact();
               con.lastname=a.Name +' '+(i+1);
               con.AccountId=a.id;
               insert con;
             }
           }
      else
      {
         list<contact> conlist=[select id,name from contact where AccountId=:a.Id];
        // system.debug('conlist'+conlist);
          list<contact> Revesre=new list<contact>();
           list<contact> del1=new list<contact>();
          
          for(Integer i = old-1; i >=a.NumberOfEmployees; i--){
            Revesre.add(conlist[i]);
            }
                  // system.debug('Revesre'+Revesre);

          for(contact con:Revesre)
          { 
               delete con;
             //  system.debug('con'+con.Name);
          }
        
      }
     
     }
    }
}