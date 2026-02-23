public class deleterow {
    public List<account> acc{get;set;}
    
    public deleterow()
    {
        acc=[select Id,Name from account limit 5];
        
    }
   public void add()
   { Integer a=10;
      System.debug('Delete was pressed'+a); 
   }
    
}