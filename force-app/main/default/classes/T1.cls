public class T1 {
    @future (callout=true)
    public static void T2(id ids)
    {
        List<Account> acclist=[select id,phone from account where id=:ids];
        for(account a:acclist)
        {  if(!acclist.isEmpty()) {
            a.phone='123';
        }
        }
        update acclist;
        
    }
}