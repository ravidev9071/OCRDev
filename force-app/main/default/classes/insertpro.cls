public class insertpro {
    public static void insertproduct(){
        //create product
        Product2 p=new Product2(Name='codingproduct',isActive=true);
        insert p;
        //create standard princbook entry
        list<pricebook2> pb=[select id from pricebook2 where isStandard=true];
        list<pricebook2> pbcustom=[select id from pricebook2 where name='My Custom pricebook'];
        pricebookentry pbe=new pricebookentry();
        pbe.UnitPrice=10;
        pbe.Pricebook2Id=pb[0].id;
        pbe.Product2Id=p.id;
        pbe.IsActive=true;
        insert pbe;
        //create custon princbook entry
        pricebookentry pbcustomentry=new pricebookentry();
        pbcustomentry.UnitPrice=10;
        pbcustomentry.Pricebook2Id=pbcustom[0].id;
        pbcustomentry.Product2Id=p.id;
        pbcustomentry.IsActive=true;
        insert pbcustomentry;
        
    }
    
}