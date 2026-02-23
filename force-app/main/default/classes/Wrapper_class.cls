public class Wrapper_class {
    @AuraEnabled
    public static AccountWithContact getAcc(String id){
        System.debug('Test'+id);
        String sObjectType = ((Id)id).getSobjectType().getDescribe().getName();
        AccountWithContact AccCon=new AccountWithContact();
        if(sObjectType=='Account'){
           AccCon.acc=[select name,type from Account where Id =:id];
        }
        else if(sObjectType=='Contact'){
        AccCon.con=[select name,email from contact where Id =:id];
        }
        else{
           AccCon.opp=[select name,stagename,closedate from Opportunity where Id =:id];
        }
        /*AccCon.Opp=[select name from Opportunity where AccountId=:AccCon.acc.id];
        AccCon.lead=[select name from lead];
        AccCon.consize=AccCon.con.size();
        AccCon.oppsize=AccCon.Opp.size();
        AccCon.leadsize=AccCon.lead.size();
        AccCon.title='Hey, This is wrapper cls';*/
        System.debug('AccCon'+AccCon);
        return AccCon;
    }
    
    public class AccountWithContact{
        @AuraEnabled public Account acc{get;set;}
        @AuraEnabled public List<contact> con{get;set;}
        @AuraEnabled public List<opportunity> opp{get;set;}
        
        /* @AuraEnabled public integer consize{get;set;}
        @AuraEnabled public integer oppsize{get;set;}
        @AuraEnabled public integer leadsize{get;set;}
        @AuraEnabled public String title{get;set;}
        @AuraEnabled public List<Lead> lead{get;set;}
        @AuraEnabled public List<Opportunity> Opp{get;set;}*/
    }
}