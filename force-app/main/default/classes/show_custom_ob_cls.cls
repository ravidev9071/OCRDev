public class show_custom_ob_cls {
    @AuraEnabled
    public static list<string> test(){
        List<String> objname=new list<String>();
        for(Schema.SObjectType objTyp : Schema.getGlobalDescribe().Values()){
            if(objTyp.getDescribe().isCustom()){
                string s1=objTyp.getDescribe().getName();
                string p=s1.replace('__c',' ');
                objname.add(p);
            }
            
        }
        return objname;
    }
}