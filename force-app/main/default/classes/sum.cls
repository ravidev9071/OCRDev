public class sum {
    public static void test(List<contact> conlist){
        //ravi kumar
         contact con=[select count__c from contact where Id =:conlist[0].id];
         System.debug(con.count__c);
    }
}