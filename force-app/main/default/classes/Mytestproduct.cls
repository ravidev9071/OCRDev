public class Mytestproduct {
    public static void tst(){
        product2 pro=[select id,name,(select Name from webkul_wws__Product_Category_Mapping__r) from product2 where id=:'01t2v00000DmJgtAAF'];
        list<webkul_wws__Product_Category_Mapping__c> lst=pro.webkul_wws__Product_Category_Mapping__r;
        set<id> catid=new set<id>();
        for(webkul_wws__Product_Category_Mapping__c d:lst){
            catid.add(d.id);
        }
        Id first = new List<Id>(catid).get(0);
        system.debug(first);
        webkul_wws__woo_commerce_categories__c ccc=[select Name from webkul_wws__woo_commerce_categories__c];
    }
}