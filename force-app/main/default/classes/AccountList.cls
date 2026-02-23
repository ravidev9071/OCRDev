public with sharing class AccountList {
    @Auraenabled
    public static List<Account> getAccounts()
    { System.debug('Tst');
     return ([Select Id, Name from Account]);
    }
}