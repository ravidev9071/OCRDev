@isTest(SeeAllData=true)
public class ProductSyncTestclass {
    @isTest
    static void ProductTestMethod(){
        Product2 pronew =new Product2(Name='TestProduct',webkul_wws__woo_Product_SKu__c='sku234212',
                                      webkul_wws__Woo_Post_Description__c='this is description',
                                      webkul_wws__woo_Post_excerpt__c='this is short description',
                                      webkul_wws__woo_product_height__c=5,
                                      webkul_wws__woo_product_weight__c=7,
                                      webkul_wws__woo_product_length__c=11
                                     );
        insert pronew;
        
        System.Test.startTest();
        
        System.Test.setMock(HttpCalloutMock.class, new ProductHttpCalloutMock()); 
        WPProductSynce.ProductInsert(pronew.Id);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://dc43-2405-201-680a-507f-dda-6e20-536e-6820.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        HttpResponse response = http.send(request);
        String result=response.getBody();
        
        String expected='{"Name": "Mock Callout","id":"45"}';
        System.assertEquals(expected,result);
        Integer code=response.getStatusCode();
        System.assertEquals(201,code);
        
        pronew.name='update product';
        update pronew;
        System.Test.stopTest();
    }
    
    @isTest
    static void CategoriesTestMethod(){
        webkul_wws__woo_commerce_categories__c ct=new webkul_wws__woo_commerce_categories__c(Name='Honda',webkul_wws__Slug__c='honda',webkul_wws__Description__c='bike');
        
        insert ct;
        System.Test.startTest();
        System.Test.setMock(HttpCalloutMock.class, new CategoriesHttpCalloutMock()); 
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://dc43-2405-201-680a-507f-dda-6e20-536e-6820.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/categories');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        //  request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        String result=response.getBody(); 
        system.debug('ravi'+result);
        String expected='{"id":41,"name":"HondaNew","slug":"hondanew","parent":0}';
        System.assertEquals(expected,result);        
        ct.name='xyz';
        update ct;
        System.Test.stopTest();
        
        
    }
    
    @isTest
    static void AddcategoriesOnproduct(){
        product2 pro =new product2(Name='mypro');
        insert pro;
        webkul_wws__woo_commerce_categories__c ct=new webkul_wws__woo_commerce_categories__c(Name='mycate');
        
        insert ct;
        webkul_wws__Product_Category_Mapping__c pcm=new webkul_wws__Product_Category_Mapping__c();
        pcm.webkul_wws__Product__c=pro.id;
        pcm.webkul_wws__woo_commerce_categories__c=ct.id;
        
        System.Test.startTest();    
        System.Test.setMock(HttpCalloutMock.class, new CategoriesHttpCalloutMock()); 
        insert pcm;
        System.Test.stopTest();     
        
    }
    
}