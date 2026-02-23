global class BatchClassPratice implements Database.Batchable<sobject>   {
    
    public Database.QueryLocator Start(Database.BatchableContext jobId){
        String query = 'SELECT Id,Name FROM Account';
        return Database.getQueryLocator(query);
    }
    public void execute(Database.BatchableContext jobId,List<Account> recordlist){
        List<Account> acclist=new List<Account>();
     
        for(Account a:recordlist){
            a.Name=a.Name+' Done';
            acclist.add(a);
        }
               
        
        update acclist;
        System.debug('Done'+recordlist);
        
    }
    public void finish(Database.BatchableContext jobId){
        
        
    }
    
    
    
    
}