@isTest
public class Test_Map {
    @isTest static void TestMapMethod(){
        /* Map<String,String> accMap=new Map<String,String>();
Account ac=new Account();
ac.Name='Test';
insert ac;
accMap.put(ac.id,ac.Name);
MapTest.MapTestMethod();*/
        Account ac=new Account();
        ac.Name='Test';
        insert ac;
        list<contact> conlist=new list<contact>();
        contact con=new contact();
        con.LastName='con';
        con.AccountId=ac.id;
        conlist.add(con);
        insert conlist;
        list<opportunity> Opplist=new list<opportunity>();
        opportunity op=new opportunity();
        op.Name='Opp con';
        op.closedate=date.today();
        op.StageName='closed won';
        op.AccountId=ac.id;
        Opplist.add(op);
        insert Opplist;
        Wrapper_class.AccountWithContact a=new Wrapper_class.AccountWithContact();
        a.acc=ac;
        a.con=conlist;
        a.opp=Opplist;
        Wrapper_class.AccountWithContact id= Wrapper_class.getAcc(con.id);
        
        AccountAndContacts.getAccount();
        
        /*Account ac=new Account();
ac.Name='Ravi';
insert ac;
Contact con=new Contact();
con.FirstName='first';
con.LastName='test';
con.AccountId=ac.id;
insert con;
AccountAndContacts.getAccountOnSearch(ac.Name);

AccountAndContacts.getContact(ac.Name);
AccountList.getAccounts();
ContactAuraController.getContactList();
customLookUpController.fetchLookUpValues(ac.Name);
highChartDemoController.getDataForChart();
Lead ld=new Lead();
ld.Company='abz';
ld.LastName='test';
insert ld;


LeadController.getLead();
LeadController.getLeadOnSearch(ld.Company);
LinechartController1.getOpportunityJSON();
lookUpController.fetchAccount(ac.Name);
MyMapController.getMyMap();*/
    }
    @isTest static void TestMapMethod1(){
        Account ac=new Account();
        ac.Name='Test';
        insert ac;
        list<contact> conlist=new list<contact>();
        contact con=new contact();
        con.LastName='con';
        con.AccountId=ac.id;
        conlist.add(con);
        insert conlist;
        list<opportunity> Opplist=new list<opportunity>();
        opportunity op=new opportunity();
        op.Name='Opp con';
        op.closedate=date.today();
        op.StageName='closed won';
        op.AccountId=ac.id;
        Opplist.add(op);
        insert Opplist;
        Wrapper_class.AccountWithContact a=new Wrapper_class.AccountWithContact();
        a.acc=ac;
        a.con=conlist;
        a.opp=Opplist;
        Wrapper_class.AccountWithContact id= Wrapper_class.getAcc(ac.id);
        
        AccountAndContacts.getAccount();
        
    }
    @isTest static void TestMapMethod2(){
        Account ac=new Account();
        ac.Name='Test';
        insert ac;
        list<contact> conlist=new list<contact>();
        contact con=new contact();
        con.LastName='con';
        con.AccountId=ac.id;
        conlist.add(con);
        insert conlist;
        list<opportunity> Opplist=new list<opportunity>();
        opportunity op=new opportunity();
        op.Name='Opp con';
        op.closedate=date.today();
        op.StageName='closed won';
        op.AccountId=ac.id;
        Opplist.add(op);
        insert Opplist;
        Wrapper_class.AccountWithContact a=new Wrapper_class.AccountWithContact();
        a.acc=ac;
        a.con=conlist;
        a.opp=Opplist;
        Wrapper_class.AccountWithContact id= Wrapper_class.getAcc(op.id);
        
        AccountAndContacts.getAccount();
        
    }
    
    @isTest static void TestMapMethod3(){
        Date myDate = Date.newInstance(1960, 2, 17);
    Date myDate1 = Date.newInstance(2020, 2, 17);
    VerifyDate.CheckDates(myDate,myDate1);
    }
    
}