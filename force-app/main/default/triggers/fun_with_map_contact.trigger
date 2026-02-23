trigger fun_with_map_contact on Contact (after insert) {
    
    if(trigger.isInsert)
    {
        Map<Id, List<contact>> accidconlist = new Map<Id, List<contact>>();
        
        for(contact con:trigger.new)
        {
            
            if(!accidconlist.containsKey(con.AccountId))
            {
                accidconlist.put(con.AccountId,new list<contact>{con});  
            }
           // accidconlist.get(con.AccountId).add(con);
            system.debug('size:::'+accidconlist.get(con.AccountId).size());
            
            
            
            
        }
        system.debug('accidconlist::'+accidconlist);
        
        
        
        
        
    }

}