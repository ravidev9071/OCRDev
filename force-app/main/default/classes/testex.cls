@isTest
public class testex {
 private static testMethod void testAccountTrigger() {
     Account a=new Account(Name='test');
     insert a;
     contact con=new contact(firstname='a',lastname='b',AccountId=a.id);
     insert con;
    contact conlist=[select lastname from contact limit 1];
  system.assertEquals('testb', conlist.LastName);
    }
    }