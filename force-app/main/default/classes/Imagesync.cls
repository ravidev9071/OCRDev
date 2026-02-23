public class Imagesync {
    public static void syncimage(Id ids){
        ContentDocumentLink a=[select LinkedEntityId,ContentDocumentId  from ContentDocumentLink where id =:ids];
        system.debug('id:--'+a.LinkedEntityId);
        system.debug('b:--'+a.ContentDocumentId);
        contentversion cv=[select id,title from contentversion where ContentDocumentId=:a.ContentDocumentId];
       
       // product2 proname= [select name from product2 where id=:a.LinkedEntityId];
       // system.debug(proname.name);
   run(cv.Id); 
    }
    
    public static void run(Id ids){
        system.debug(ids);
         ContentDistribution publicLink = new ContentDistribution(ContentVersionId = ids, 
                                                                 Name='External Link',
                                                                 PreferencesNotifyOnVisit = false);
        
        insert publicLink;
        publicLink = [SELECT DistributionPublicUrl, ContentDocumentId
                      FROM ContentDistribution 
                      WHERE Id = :ids];
        System.debug('View product: ' + publicLink.DistributionPublicUrl);
        
    }
}