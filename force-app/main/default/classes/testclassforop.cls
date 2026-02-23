@isTest
private  class testclassforop {
    @isTest static void test(){
    Account ac=new Account(Name='test');
    insert ac;
    Opportunity op=new Opportunity(Name='opptest',stageName='Prospecting',CloseDate=date.today(),AccountId=ac.id);   
    insert op;
        system.debug(op);
     System.Test.startTest();
      Database.DeleteResult result=Database.delete(ac.id,false);
     //delete[select id from account];
        System.Test.stopTest();
                System.debug('!result.isSuccess():::'+result.isSuccess());

    }
}