public class Wrapper_Test{
    @AuraEnabled
    public static Wrapper getAcc()
    {  
        Wrapper wrap=new Wrapper();
        wrap.str='This is wrapper example of wrapper';
        wrap.a=5;
        wrap.acc=[select Id,Name,type from Account limit 1];
        wrap.conlist=[select Id,LastName,Email from Contact where AccountId=:wrap.acc.id];
        return wrap;
    }
    public class Wrapper{
        @AuraEnabled public String str{get;set;}  
        @AuraEnabled public Integer a{get;set;}  
        @AuraEnabled public Account acc{get;set;}  
        @AuraEnabled public List<Contact> conlist{get;set;}  
    }
}