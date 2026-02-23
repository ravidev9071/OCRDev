//if account name changes then count increment
//Insert account name in sfdc
//then update account name 
//name should not be condition both are not same
//count variable should be increment
//
@isTest
public class hellotest {
static testMethod void validateHelloWorld() {
   account acc=new account();
   acc.name='test1q';
   insert acc;
    
   for(account ac:[select name from account where name like :'test1q']) 
   {
       ac.name=ac.name+'ac';
   }
    for(account a:[select name from account where name like :'test1q ac'])
    {
        if('test1q'!='test1q ac')
        {
            
        }
    }
 }
}