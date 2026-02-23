public class ProductInsert {
    public static void add()
    {
        product2 pro=new product2();
        pro.Name='iphone7';
        pro.IsActive=true;
        insert pro;
        
        Pricebook2 pri=new Pricebook2();
        pri.Name='BOOK1';
        pri.IsActive=true;
        insert pri;   
        
        PricebookEntry pbe=new PricebookEntry();
        pbe.Pricebook2Id=pri.id;
        pbe.Product2Id=pro.Id;
        
        pbe.UseStandardPrice=true;
        pbe.UnitPrice=10000;
        pbe.IsActive=true;
        insert pbe;
    }
    
}