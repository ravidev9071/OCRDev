public class UploadImage {
    public static void Insertpubliclink(id ids){
        ContentDistribution publicLink = new ContentDistribution(ContentVersionId = ids, 
                                                                 Name='External Link',
                                                                 PreferencesAllowViewInBrowser=true,
                                                                 PreferencesAllowOriginalDownload= true,
                                                                 PreferencesPasswordRequired=false,
                                                                 PreferencesLinkLatestVersion=true,
                                                                 PreferencesNotifyOnVisit = false);
        
        insert publicLink;
        ContentVersion CDI =[select ContentDocumentId from ContentVersion where Id=:ids];
        updateimageonproduct(publicLink.id,CDI.ContentDocumentId);
    }
    @future (callout=true)
    public static void updateimageonproduct(Id ids, Id cdi){
        List<contentdocument> document=[select Id,  OwnerId, Title, PublishStatus, LatestPublishedVersionId, ParentId,
                                        FileType, FileExtension, SharingOption from ContentDocument where id=:cdi];
        
        String Title=document[0].Title;
        String FileExtension=document[0].FileExtension;
        String imagename=Title+'.'+FileExtension;
        String s2 = imagename.replace(' ', '-');
        system.debug(s2);
        List<contentdocumentlink> Cdl=[select LinkedEntityId,ContentDocument.Title from contentdocumentlink where ContentDocumentId=:cdi];
        Cdl.sort();
        system.debug(cdl);
        set<id> proid=new set<id>();
        for(contentdocumentlink cd:CDl){
            proid.add(cd.LinkedEntityId);
        }
        Id first = new List<Id> (proid).get(1); 
        product2 productid=[select id,Name,webkul_wws__Woo_Product_ID__c from product2 where Id=:first];
        system.debug('test:::::'+productid.webkul_wws__Woo_Product_ID__c);
        ContentDistribution publicLink = [SELECT DistributionPublicUrl, ContentDocumentId,ContentDownloadUrl,PdfDownloadUrl
                                          FROM ContentDistribution 
                                          WHERE Id = :ids];
        System.debug('publicLink: ' + publicLink.DistributionPublicUrl);
        System.debug('ContentDownloadUrl: ' + publicLink.ContentDownloadUrl);
        
        
        JSONGenerator gen = JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeFieldName('images');
        gen.writeStartArray();
        gen.writeStartObject();
        gen.writeStringField('src','http://localhost/wpsfnew/wordpress/wp-content/uploads/2021/12/'+imagename);
        gen.writeEndObject();
        gen.writeEndArray();
        gen.writeEndObject();
        String pretty = gen.getAsString();
        system.debug(pretty);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://2102-2402-8100-258b-c51c-bc9a-5624-12de-9681.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/products/'+
                            productid.webkul_wws__Woo_Product_ID__c);
        request.setMethod('PUT');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody(pretty);
        request.setTimeout(120000);
        HttpResponse response = http.send(request);
        system.debug(response);
        system.debug(response.getBody());
    }
    
}