public class customLookUpController {
    @AuraEnabled
    public static List < sObject > fetchLookUpValues(String searchKeyWord) {
        String searchKey = searchKeyWord + '%';
        System.debug('Test:::'+searchKey);
        List < sObject > returnList = new List < sObject > ();
        String sQuery =  'select id, Name from Student__c where Name LIKE: searchKey order by createdDate DESC limit 15';
        List < sObject > lstOfRecords = Database.query(sQuery);
        for (sObject obj: lstOfRecords) {
            returnList.add(obj);
        }
                return returnList;

    }
}