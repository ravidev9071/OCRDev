public class coninfo {
    public static void con(List<contact> con123)
    {
        set<id> accid=new set<id>();
        for(contact con1:con123) {
            accid.add(con1.AccountId);
        }        
      
        map<id,account> map1=new map<id,account>([select Name from account where id IN:accid]);
        for(contact con1:con123){ 
          if(con1.AccountId!=null){ 
              con1.LastName=map1.get(con1.AccountId).Name+con1.LastName;
          }
        }
    }
}