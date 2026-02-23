public class js_apex {
    public static void test(){
        Account acc = new Account(Name = 'Account Name', Phone = '8888888888', Industry = 'Agriculture');
        insert acc;
        //Code to convert Account to JSON string
        String str = JSON.serialize(acc);
        Map<String, Object> m = (Map<String, Object>) JSON.deserializeUntyped(str);
system.debug('keyset::'+m.keyset());
        system.debug('values::'+m.values());
//Map<String, Object> m2 = (Map<String, Object>) m.get('Phone');
        system.debug('m2::'+m.get('attributes'));

        //list<account> acc1=new list<account>([acc]); 
       // map<string,account> s=new map<string,account>(str);
//system.debug(s);

        
       // Code to convert JSON string to Account
       // Account acc1 = (Account)JSON.deserialize(str, Account.Class);
       // system.debug('Account Data - ' + acc1);
    }
}