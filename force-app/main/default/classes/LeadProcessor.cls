global class LeadProcessor implements Database.Batchable<sObject>{
    global Database.QueryLocator start(Database.BatchableContext BC) {
        String query = 'SELECT Id, Name FROM Lead';
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext BC, List<Lead> LeadRecord) {
  
        for(Lead ld:LeadRecord){
            
            ld.LeadSource='Dreamforce';
        }
     update LeadRecord;
    }
    global void finish(Database.BatchableContext BC) {
        
    }
    
    
}