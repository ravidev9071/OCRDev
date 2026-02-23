public class AccountAndContacts {
    @AuraEnabled
    public static List<Account> getAccount() {
        System.debug('Test');
        return[SELECT Id, Name,Type FROM Account where Id IN (SELECT AccountId FROM contact) limit 4];
    }
    @AuraEnabled
    public static List<Account> getAccountOnSearch(String search) {
        System.debug('Test');
        String searchKey = search + '%';
        return[SELECT Id, Name, Phone, Type, NumberOfEmployees,Rating FROM Account where Id IN (SELECT AccountId FROM contact) AND Name LIKE: searchKey limit 3];
    }
    @AuraEnabled
    public static List<contact> getContact(String name) {
        System.debug('Test1:::'+name);
        return [Select Name,phone,email,Birthdate from contact where account.name=:name];
    }
    @AuraEnabled
    public static Account getAccountwithPhonedetails(String Id)
    { 
        System.debug('Test::::'+Id);  
        return[SELECT Id,phone, NumberOfEmployees,Rating FROM Account where Id =:Id];
    }
}