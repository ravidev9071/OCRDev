public class MapTestCon {
    public static void Test(){
        Map<Id,List<Contact>> abc=new Map<Id,List<Contact>>();
        for(contact con:[select Id,AccountId,Name from contact]){
            if(abc.containsKey(con.AccountId)){
                abc.put(con.accountId,new list<Contact>{con});
                
            }
            else{
                
            }
        }
        System.debug(abc);
        
    }
}