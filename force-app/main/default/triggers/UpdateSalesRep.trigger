trigger UpdateSalesRep on Account(Before insert, Before update)
{
    // set<Id> setAccowner = new.set<Id>();
    Set<Id> setAccowner=new set<Id>();
    for(Account Acc : trigger.New)
    { 
        setAccowner.add(Acc.ownerId);
    }
    
    Map<Id, user> usermap = new Map<Id, user>([SELECT Name FROM user WHERE Id IN: setAccowner]);
    for(Account Acc : Trigger.New)
    {
        user usr = usermap.get(Acc.ownerId);
        system.debug(usermap.get(Acc.ownerId));
        Acc.sales_rep__c = usr.Name;
    }
}