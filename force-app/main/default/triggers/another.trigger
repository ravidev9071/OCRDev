trigger another on Account (after insert) {

    map<Id,Account> mp=new map<Id,Account>(trigger.new);
    if(!mp.isEmpty())
    {
    system.debug('keySet:::'+mp.keySet());
    system.debug('values:::'+mp.values());
    system.debug('size:::'+mp.size());
       system.debug('size:::'+mp.isEmpty());
    }
    else
    {
             system.debug('else');
   
    }
    for(Id ac :mp.keySet())
    { 
        if(mp.containsKey(ac))        
        system.debug('Id:::'+mp.get(ac).Name);
        else
        system.debug('else');
    }



    
}