trigger Cooper12 on Account (before update) {
    if(trigger.isBefore)
    {
        system.debug('helllo');
    }
    /*{   Map<id,account> mp=[(trigger.newMap)];
        
        for(account a:)
        {
            system.debug('New map:::'+a);
        }

        
    }*/
   /* if(trigger.isAfter)
    {
        system.debug('after trigger :::'+trigger.newMap+' '+trigger.oldMap);
    }*/
        }