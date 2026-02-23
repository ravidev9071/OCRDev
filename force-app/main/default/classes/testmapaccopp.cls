public class testmapaccopp {
 
    public static void test()
    {
        map<id,list<opportunity>> accopplist=new map<id,list<opportunity>>();
      
         for(Account a:[select id,name,(select id,name from opportunities) from account where id In (select accountid from opportunity)])
         {
           if(accopplist.isEmpty())
           {
               
               accopplist.put(a.id,new list<opportunity>{a.opportunities});
           }
             else
                 
                            accopplist.put(a.id,a.opportunities);

             
         }
        
        system.debug('keyset::::'+accopplist.keySet());
         system.debug('values::::'+accopplist.values());
        
        
    }
}