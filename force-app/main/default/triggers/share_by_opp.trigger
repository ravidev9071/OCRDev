trigger share_by_opp on Opportunity (after insert,after update) {
    
    list<OpportunityShare> oslist=new list<OpportunityShare>();
    for(Opportunity op: trigger.new)
    { 
        if(op.Amount>2000)
        {
            OpportunityShare os=new OpportunityShare();
            os.OpportunityAccessLevel='Edit';
            os.OpportunityId=op.id;
            os.RowCause='Manual';
            os.UserOrGroupId='0052v00000fc83gAAA';
            oslist.add(os);
        }
    }
    if(oslist.size()>0)
    { insert oslist;
     system.debug('oslist:::'+oslist);
    }
    
    
}