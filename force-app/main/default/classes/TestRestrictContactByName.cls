@isTest
public class TestRestrictContactByName {
    static testmethod void tstlst()
    {
       contact con=new contact(lastname='INVALIDNAME');
        insert con;
    }
}