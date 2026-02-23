@isTest()
public class test_last {
    static testmethod void tstlst()
    {
       contact con=new contact(lastname='ravi');
       insert con;
        system.assertEquals(con.LastName, 'ravi');
        system.assertNotEquals(con.LastName, 'ravi1');
    }
}