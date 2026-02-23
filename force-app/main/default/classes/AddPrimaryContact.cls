public class AddPrimaryContact implements Queueable {
        private Contact c;
        private String s;
    public AddPrimaryContact(Contact c,String s){
        this.c=c;
        this.s=s;
     }
     public void execute(QueueableContext context) {
        
        List<Account> acclist=[select Id,Name,(select id,lastname from contacts) from Account Where BillingState =:s];
        list<contact> conlist=new list<contact>();
        for(Account ac:acclist){
            contact con=c.clone(false,false,false,false);
            con.lastname='akf';
            con.AccountId=ac.id;
            conlist.add(con);
          }
        insert conlist;
        
    }
    
}