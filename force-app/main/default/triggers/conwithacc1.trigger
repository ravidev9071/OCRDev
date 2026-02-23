trigger conwithacc1 on Contact (after insert,after update) {
    if(trigger.isInsert||trigger.isUpdate)
    {
        map<id,contact> conlist=new map<id,contact>(trigger.new);
        list<contact> finalconlist=[select id,name,description,AccountId from contact where id =:conlist.values()];
        system.debug('conlist::::'+conlist);
        system.debug('conlistvalues::::'+conlist.values());
        system.debug('conlistkeyset::::'+conlist.keyset());
        set<id> conid=conlist.keyset();
        //set<id> accid=new set<id>();
        Map<id,contact> acckeylist=new Map<id,contact>();
        for(contact c : conlist.values())
        {
            if(c.AccountId!=null)
            {
                acckeylist.put(c.AccountId,c);      
            }
        }
        system.debug('accountid::'+acckeylist.keyset());
        system.debug('accountid::'+acckeylist.values());
        
        list<account> acclist=[select id,name,description from account where Id =:acckeylist.keyset()];
        map<id,account> accmap=new map<id,account>();
        for(account a:acclist)
        { 
            accmap.put(a.id,a);
        }
        //list<contact> cc=new list<contact>();
        for(contact c1:finalconlist)
        { if(c1.AccountId!=null&&checkRecursive.runOnce())
        { system.debug('testing :::::'+accmap.get(c1.AccountId).description);
         c1.Description=accmap.get(c1.AccountId).description;
        update c1;
        }   
         else
         { 
             if(checkRecursive.runOnce())
             {
                 system.debug('if if');
              c1.Description=''; 
         // cc.add(c1);
           update c1;
             }
         }
        }
        
    }
    }