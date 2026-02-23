public class batchForinsertingAccounts implements Queueable {
    public void execute(QueueableContext context) {
      //  count=0;
        list<Account> Llist = new list<Account>();
        for(integer i=0;i<=20000 ;i++){
            Account a = new account();
            a.name = 'TulasiRam'+i;
          //  Llist.add(acc);
        //    count++;
        }
        
        database.insert(Llist);    
    }
}