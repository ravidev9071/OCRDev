trigger InsertOpp on Campaign (after update) {
    
    if(trigger.isupdate)
    {  
        List<Opportunity> opp =new List<Opportunity>();
        system.debug('trigger.new::::::::::'+trigger.new); 
        
       
        for(campaign cmp :trigger.new)
        {
            
            system.debug('cmp::::::::::'+cmp.NumberOfOpportunities);        
            
        }   
        
        
    }
    
}