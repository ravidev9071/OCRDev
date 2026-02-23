@isTest
public class Test_CreateCon {
    @isTest static void TestCon(){
        Account acc=new Account();
        acc.Name='Test';
        acc.Employee__c=5;
        insert acc;
        
        contact con=new contact();
        con.LastName='Test con';
        con.AccountId=acc.id;
        insert con;
       
        Account updatetest=new Account();
        updatetest=[select name,Employee__c from Account where Name='Test'];
        updatetest.Employee__c=9;
        update updatetest;
    
    }
    
}