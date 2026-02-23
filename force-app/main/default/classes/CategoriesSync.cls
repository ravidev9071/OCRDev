public class CategoriesSync {
    @future (callout=true)
    public static void Updatecategories(Id ids){
        webkul_wws__woo_commerce_categories__c catedetail=[select webkul_wws__Slug__c,Name,webkul_wws__Description__c,webkul_wws__woo_category_id__c
                                                           from webkul_wws__woo_commerce_categories__c where Id=:ids];
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        if(catedetail.Name!=null){
            gen.writeStringField('name',catedetail.Name);
        }
        if(catedetail.webkul_wws__Slug__c!=null){
            gen.writeStringField('slug',catedetail.webkul_wws__Slug__c);
        }
        if(catedetail.webkul_wws__Description__c!=null){
            gen.writeStringField('description',catedetail.webkul_wws__Description__c);  
        }
        gen.writeFieldName('image');
        gen.writeStartObject();
        gen.writeStringField('src','http://demo.woothemes.com/woocommerce/wp-content/uploads/sites/56/2013/06/T_2_front.jpg');
        gen.writeEndObject();
        gen.writeEndObject();
        String pretty = gen.getAsString();
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/categories/'+catedetail.webkul_wws__woo_category_id__c);
        request.setMethod('PUT');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
    }
    @future (callout=true)
    public static void customendpoints(ID ids){
        webkul_wws__woo_commerce_categories__c catedetail=[select webkul_wws__Slug__c,Name,webkul_wws__woo_category_id__c,webkul_wws__Description__c,webkul_wws__Parent_category__c from 
                                                           webkul_wws__woo_commerce_categories__c where Id=:ids];
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeStringField('key', 'SFflag');
        gen.writeStringField('value', '1');
        gen.writeStringField('meta_key', 'categoryid');
        gen.writeStringField('meta_value', ids);
        gen.writeStringField('name', catedetail.Name);
        if(catedetail.webkul_wws__Slug__c!=null){
            gen.writeStringField('slug', catedetail.webkul_wws__Slug__c);
        }
        if(catedetail.webkul_wws__Description__c!=null){
            gen.writeStringField('description', catedetail.webkul_wws__Description__c);
        }
        
        gen.writeEndObject();
        String pretty = gen.getAsString();
        system.debug(pretty);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/my/v1/custom_meta');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        String result=response.getBody(); 
        system.debug('custom api new:::'+result);
        
        catedetail.webkul_wws__woo_category_id__c=decimal.valueOf(result);
        utility.isFutureUpdate = true;
        
        update catedetail;
        
    }
    
    public static void uncheck(Id ids){
        webkul_wws__woo_commerce_categories__c cat=[select WP__c from webkul_wws__woo_commerce_categories__c where Id=:ids];
        cat.WP__c=false;
        utility.isFutureUpdate = true;
        update cat;
        system.debug(cat.WP__c);
    }
    
    
}