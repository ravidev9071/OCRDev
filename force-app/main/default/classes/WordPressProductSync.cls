public class WordPressProductSync {
    @future (callout=true)
    public static void ProductSync(Id ids){
        /*  String key ='ravi';
String value ='ravi';
String endpoint='https://3c6d-139-167-163-96.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/';
Http http = new Http();
HttpRequest request = new HttpRequest();
request.setEndpoint(endpoint);
request.setMethod('GET');
Blob headerValue = Blob.valueOf(key + ':' + value);
String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
request.setHeader('Authorization', authorizationHeader);
HttpResponse response = http.send(request);
String result=response.getBody(); 
List<Object> fieldList = (List<Object>)JSON.deserializeUntyped(result);   
for(Object fld : fieldList){    
Map<String,Object> data = (Map<String,Object>)fld;
system.debug(data.get('name'));
}
*/
        list<product2> prolist=[select Name,webkul_wws__woo_Product_SKu__c,webkul_wws__Woo_Post_Description__c,webkul_wws__woo_Post_excerpt__c,
                          webkul_wws__woo_product_height__c,webkul_wws__woo_product_weight__c,webkul_wws__woo_product_length__c,
                          (Select name,webkul_wws__woo_commerce_categories__c from webkul_wws__Product_Category_Mapping__r)
                          from Product2 where Id=:ids]; 
   //   system.debug(prolist.webkul_wws__Product_Category_Mapping__r);
        list<webkul_wws__Product_Category_Mapping__c> Product_Category=prolist[0].webkul_wws__Product_Category_Mapping__r;
        Set<Id> catid= new Set<Id>();
        for(webkul_wws__Product_Category_Mapping__c pc:Product_Category){
            
            catid.add(pc.webkul_wws__woo_commerce_categories__c);
        }
        //system.debug(catid);
        webkul_wws__woo_commerce_categories__c catdata=[select Name from webkul_wws__woo_commerce_categories__c where id=:catid];
       system.debug(catdata.name);        
        /*
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        if(prolist.Name!=null){
        gen.writeStringField('name', prolist.Name);
        }
        
        gen.writeStringField('type','simple');
        gen.writeStringField('regular_price','1.21');
        
        if(prolist.webkul_wws__woo_Product_SKu__c!=null){
         gen.writeStringField('sku',prolist.webkul_wws__woo_Product_SKu__c);
        }
        if(prolist.webkul_wws__Woo_Post_Description__c!=null){
               gen.writeStringField('description',prolist.webkul_wws__Woo_Post_Description__c);
             }
        if(prolist.webkul_wws__woo_Post_excerpt__c!=null){
                    gen.writeStringField('short_description',prolist.webkul_wws__woo_Post_excerpt__c);
            }
        if(prolist.webkul_wws__woo_product_height__c!=null){
        gen.writeNumberField('height',prolist.webkul_wws__woo_product_height__c);
        }
        if(prolist.webkul_wws__woo_product_weight__c!=null){
         gen.writeNumberField('width',prolist.webkul_wws__woo_product_weight__c);   
        }
        if(prolist.webkul_wws__woo_product_length__c!=null){
          gen.writeNumberField('length',prolist.webkul_wws__woo_product_length__c);
          }
        gen.writeEndObject();
        String pretty = gen.getAsString();
      //  system.debug(pretty);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://cdb9-2405-201-680a-507f-2cf1-1076-af0a-f262.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        HttpResponse response = http.send(request);
        
        
        System.debug(response.getBody());
        
        */
    }
}