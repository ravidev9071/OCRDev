global with sharing class Country_Name {
    public static Country__c ctry { get; set; }
    @RemoteAction
    global static  Country__c getCountry()
    {
        ctry=[select Name,Country_Name__c,regions__c from Country__c limit 1]; 
        system.debug(ctry);
        return ctry;
    }
}