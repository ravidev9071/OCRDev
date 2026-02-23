public class DisplayListofRecordsUsingDataTable {
    @AuraEnabled
    public static list<lead> fetchLeadRecords(){
        return [select LastName,Company,Status,CreatedDate from Lead Order By createdDate DESC LIMIT 5];        
    }
}