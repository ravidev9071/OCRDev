public class AccountInsert {
    
    public static List<Account> getAcc(Integer num){
        List<Account> acclist=new List<Account>();
        for(Integer i=0;i<num;i++){
            Account acc=new Account();
            acc.Name='Testing '+i;
            acclist.add(acc);
        }
        if(acclist.size()>0){
            insert acclist;
        }
        return acclist;
    }
}