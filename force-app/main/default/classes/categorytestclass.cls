@isTest
public class categorytestclass {
@isTest
    static void Insertcheck(){
        webkul_wws__woo_commerce_categories__c cat=new webkul_wws__woo_commerce_categories__c();
        cat.Name='mycat';
        system.Test.setMock(HttpCalloutMock.class, new categorymock());
        insert cat;
        
    }
}