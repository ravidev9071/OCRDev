public class LeadController {
    @AuraEnabled
    public static List<Lead> getLead() {
        System.debug('Test');
        List<Lead> leadRec=[select Id,FirstName,LastName,Company,Email,phone,Street,city from lead limit 10];
        return leadRec;
    }
    @AuraEnabled
    public static List<Lead> getLeadOnSearch(String search) {
        System.debug('Test:::'+search);
        String searchKey = search + '%';
        List<Lead> leadRec=[select Id,FirstName,LastName,Company,Email,phone,Street,city from lead where Company LIKE: searchKey limit 10];
        return leadRec;
    }
}