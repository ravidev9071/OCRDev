public class AddCategoiresOnproduct {
    @future (callout=true)
    public static void AddCategoriesOnProduct(Id ids){
        webkul_wws__Product_Category_Mapping__c PCM=[select Name,webkul_wws__Product__c,
                                                     webkul_wws__woo_commerce_categories__c  
                                                     from webkul_wws__Product_Category_Mapping__c where Id=:ids];
        Id proid=PCM.webkul_wws__Product__c; 
        Id catid=PCM.webkul_wws__woo_commerce_categories__c;
        Product2 prodata=[select Name,webkul_wws__Woo_Product_ID__c from product2 where id=:proid];
        webkul_wws__woo_commerce_categories__c catdata=[select Name,webkul_wws__woo_category_id__c from 
                                                        webkul_wws__woo_commerce_categories__c where Id=:catid];
        system.debug(catdata.webkul_wws__woo_category_id__c);
        
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeFieldName('categories');
        gen.writeStartArray();
        gen.writeStartObject();
        gen.writeStringField('id',String.valueof(catdata.webkul_wws__woo_category_id__c));
        gen.writeEndObject();
        gen.writeEndArray();
        gen.writeEndObject();
        String pretty = gen.getAsString();
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://dc43-2405-201-680a-507f-dda-6e20-536e-6820.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/'+prodata.webkul_wws__Woo_Product_ID__c);
        request.setMethod('PUT');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
     }
}