trigger countIncrement on Account (before update)
{
 
    for(Account ac:trigger.new){
        if(ac.name!=trigger.oldmap.get(ac.Id).Name)
        {
            ac.Count__c=ac.Count__c+1;
        }
    } 
    
}