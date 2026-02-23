public class ProductExample {
    public static void Product()
    {
      /*  product2 prolist=new product2();
        prolist.Name='Hp';
        insert prolist;
        System.debug('insert successfully');*/
      /*pricebook2 prc=new pricebook2();
        prc.name='My Custom pricebook';
        insert prc;
        Pricebook2 pb = [Select id from Pricebook2 where isStandard = true];
        pricebookentry entry=new pricebookentry();
        entry.Pricebook2Id=pb.Id;
        entry.Product2Id='01t2v00000BRmN6';
        entry.UnitPrice=10000;
        entry.UseStandardPrice=false;
        entry.IsActive=true;
        insert entry;*/
        Pricebook2 pb1 = [Select id from Pricebook2 where name = 'My Custom pricebook'];
        pricebookentry entrynew=new pricebookentry();
        entrynew.Pricebook2Id=pb1.Id;
        entrynew.Product2Id='01t2v00000BRmKX';
        entrynew.UnitPrice=243724;
        entrynew.IsActive=true;
        insert entrynew;
        
        
        
    }
}