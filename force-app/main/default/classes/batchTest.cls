//start()
//execute()
//finish()
global class batchTest implements Database.Batchable<sObject>{
    
    global database.QueryLocator start(database.BatchableContext BC){
        String acc='select id from account';
        return database.getQueryLocator(acc);
    }
    global void execute(database.BatchableContext BC,list<account> acclist){
        
        for(account ac:acclist)
        {
            system.debug('hello'+ac);
        }
        
    }
    global void finish(database.BatchableContext BC){
        
    }
    
}