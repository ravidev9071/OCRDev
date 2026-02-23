public class TriggEx {

    public static void tri(List<Product2> pro)
    {   
        product2 pro1=[select id from product2 where id =:pro];
        Pricebook2 pb = [Select id from Pricebook2 where isStandard = true];
        pricebookentry entry=new pricebookentry();
        entry.Pricebook2Id=pb.Id;
        entry.Product2Id=pro1.id;
        entry.UnitPrice=10000;
        entry.UseStandardPrice=false;
        entry.IsActive=true;
        insert entry;       	
        Pricebook2 pb1 = [Select id from Pricebook2 where name = 'My Custom pricebook'];
        pricebookentry entrynew=new pricebookentry();
        entrynew.Pricebook2Id=pb1.Id;
        entrynew.Product2Id=pro1.id;
        entrynew.UnitPrice=243724;
        entrynew.IsActive=true;
        insert entrynew;
    }
    
}