public class find_id {
    public static void test(Id id1)
    {
       
        string Id;
        Integer c=1;
       if(c==1)
       {
                 Id=[select Id from Account where Id=:id1].toString();
                  // Id1.toString();
       }
        else if(c==0)
        {
                  Id=[select Id from Contact where Id=:id1].toString();
 
        }
        else{
                   Id=[select Id from Opportunity where Id=:id1].toString();
                      
        }
        system.debug('Id::'+Id);
        
        
    }
}