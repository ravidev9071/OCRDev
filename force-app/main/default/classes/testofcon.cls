@isTest
public class testofcon {
    @isTest static void test(){
       Account ac=new Account(Name='test',NumberOfEmployees=5);
       insert ac;
       list<contact> conlist=[select Name from contact];
        for(contact con : conlist)
        {
                 system.debug('5:::'+con.Name);
         }
        list<account> ab=[select name,NumberOfEmployees from Account];
        for(account a:ab)
        {
            a.NumberOfEmployees=7;
            update a;
        }
        
               list<contact> conlist1=[select Name from contact];
 for(contact con : conlist1)
        {
                 system.debug('7 ::'+con.Name);
         }
        
    for(account a:ab)
        {
            a.NumberOfEmployees=3;
            update a;
        }
         list<contact> conlist2=[select Name from contact];
 for(contact con : conlist2)
        {
                 system.debug('3  :::'+con.Name);
         }
    }
    
}