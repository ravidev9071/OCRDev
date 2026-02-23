public class Account_map {
    public void Acc_Map()
    {
        Account ac=new Account(Name='New');
         //insert ac;
                
        if(ac.id!=null)
        {
            System.debug('Id');
        }
        else
        {
         System.debug('NNOT');   
        }
    }
}