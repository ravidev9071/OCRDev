public class JsonTest {
    public static void Acc(){
        Student__c acc=[select Name from Student__c limit 1];
        
        system.debug('acc::'+acc);
        
        string str=  Json.serialize(acc);
        system.debug('str::'+str);
        
    }
}