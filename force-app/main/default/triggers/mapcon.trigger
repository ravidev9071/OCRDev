trigger mapcon on Contact (before insert) {
    set<id> id=new set<id>();
    for(contact con : trigger.new)
    {
        id.add(con.AccountId);
           
    }
    
    map<Id,account> acclist=new map<Id,account>([select Id,name,description from account where id=:id]);
    for(contact con : trigger.new)
    { if(con.AccountId!=null&&acclist.containsKey(con.AccountId))
       {
            con.description=acclist.get(con.AccountId).description;
           System.debug('done');
         }
       }
    }