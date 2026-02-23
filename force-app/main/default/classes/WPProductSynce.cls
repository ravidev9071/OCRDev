public class WPProductSynce {
    @future (callout=true)
    public static void ProductInsert(Id ids){
        
        product2 prolist=[select Name,webkul_wws__Woo_Product_ID__c,webkul_wws__woo_Product_SKu__c,webkul_wws__Woo_Post_Description__c,
                          webkul_wws__woo_Post_excerpt__c,
                          webkul_wws__woo_product_height__c,webkul_wws__woo_product_weight__c,webkul_wws__woo_product_length__c
                          from Product2 where Id=:ids]; 
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeFieldName('meta_data');
        gen.writeStartArray();
        gen.writeStartObject();
        gen.writeStringField('key', 'ProductId');
        gen.writeStringField('value', ids);
        gen.writeEndObject();
        gen.writeStartObject();
        
        gen.writeStringField('key', 'SFflag');
        gen.writeStringField('value', '1');
        
        
        gen.writeEndObject();
        gen.writeEndArray();
        if(prolist.Name!=null){
            gen.writeStringField('name', prolist.Name);
        }
        
        gen.writeStringField('type','simple');
        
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
        system.debug(pretty);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        String result=response.getBody();
        system.debug(result);
        system.debug(response.getStatusCode());
        system.debug(response.getStatus());
        Object fieldList = JSON.deserializeUntyped(result);   
        Map<String,Object> data = (Map<String,Object>)fieldList;
        system.debug(data.get('id'));
        
        list<product2> prolistNew=[select id,webkul_wws__Woo_Product_ID__c from product2 where Id=:ids];
        for(product2 pro:prolistNew){
            pro.webkul_wws__Woo_Product_ID__c=String.ValueOf(data.get('id'));
             pro.webkul_wws__woo_Post_id__c=(Decimal)data.get('id');
            utility.isFutureUpdate = true;
        } 
        update prolistNew;
        
    }
    @future (callout=true)
    public static void ProductUpdate(Id ids){
        
        Product2 Prodata=[select name,webkul_wws__Woo_Product_ID__c,webkul_wws__woo_Product_SKu__c,webkul_wws__Woo_Post_Description__c,webkul_wws__woo_Post_excerpt__c,
                          (select Name from webkul_wws__Product_Category_Mapping__r)
                          from product2 where id=:ids];
        String id=Prodata.webkul_wws__Woo_Product_ID__c;
        system.debug('product id:::'+id);
        Id stdid=[SELECT Id From Pricebook2 
                  WHERE IsStandard = true].Id;
        
        List<PricebookEntry> entries = [SELECT unitprice FROM PricebookEntry WHERE Product2Id = :ids and Pricebook2Id = :stdid];
        
        
        Id customid=[SELECT Id From Pricebook2 
                     WHERE IsStandard = false].Id;
        List<PricebookEntry> custom = [SELECT unitprice FROM PricebookEntry WHERE Product2Id = :ids and Pricebook2Id = :customid];
        
     //   system.debug('custom------'+custom);
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeFieldName('meta_data');
        gen.writeStartArray();
        gen.writeStartObject();
        gen.writeStringField('key', 'SFflag');
        gen.writeStringField('value', '1');
        
        
        gen.writeEndObject();
        gen.writeEndArray();
        
        
        if(Prodata.Name!=null){
            gen.writeStringField('name', Prodata.Name);
        }    
        if(Prodata.webkul_wws__woo_Product_SKu__c!=null){
            gen.writeStringField('sku',Prodata.webkul_wws__woo_Product_SKu__c);
        }
        if(Prodata.webkul_wws__Woo_Post_Description__c!=null){
            gen.writeStringField('description',Prodata.webkul_wws__Woo_Post_Description__c);
        }
        if(Prodata.webkul_wws__woo_Post_excerpt__c!=null){
            gen.writeStringField('short_description',Prodata.webkul_wws__woo_Post_excerpt__c);
        }
        if(entries.size() > 0){
            gen.writeStringField('regular_price',string.valueof(entries[0].unitprice));
        }
        if(custom.size() > 0){
            gen.writeStringField('sale_price',string.valueof(custom[0].unitprice));
        }
        
        gen.writeEndObject();
        String pretty = gen.getAsString();
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/'+id);
        request.setMethod('PUT');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        system.debug(response);
    }
    public static void uncheck(Id ids){
        product2 pro=[select Id,WP__c from product2 where Id=:ids];
        pro.WP__c=false;
        utility.isFutureUpdate = true;
        update pro;
        system.debug(pro.WP__c);
    }
    
}