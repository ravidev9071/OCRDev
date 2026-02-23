public class MapTest {
    public static void MapTestMethod(){
        
        Map<integer,String> mp=new Map<integer,String>();
        
        mp.put(1,'Ravi');
        mp.put(2,'Kumar');
        mp.put(3,'Singh');
        
        Boolean b= mp.containsKey(1);
        
        System.assertEquals(true, b);

        /*Map<String,String> accMap=new Map<String,String>();
        for(Account ac:[select Id,Name from Account]){
            system.debug(ac);
            if(accMap.containsKey(ac.id)){
                System.debug('No');
            }
            else
            {
                accMap.put(ac.Id,ac.Name);
            }
        }
        for(String id:accMap.keyset())
        { 
            if(accMap.containsKey(id)){
               // System.debug('Account id is:::'+id+' '+'Account Name'+accMap.get(id));  
            }
            else{
               // System.debug('Account id is:::'+id+' '+'Account Name'+accMap.get(id));  
            }
        }
        System.debug('accMap.size()'+accMap.size());*/
    }
}