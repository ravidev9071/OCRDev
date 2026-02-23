public class AccountCreation {
    public static void AccountCreate(String name)
    {  
        Account acc=new Account();
        acc.Name=name;
        insert acc;
    }
}