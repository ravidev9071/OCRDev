public class getUrl {
    @AuraEnabled
    public static String getVisualforceRelativeURL(String communityName, String pageName) {
        String siteUrl = Site.getMasterLabel();
        String returnUrl = '/apex/' + pageName;
        
        if (siteUrl != null && siteUrl.contains(communityName) ) {
            returnUrl = '/' + communityName + '/apex/' + pageName;
        }
        return returnUrl;
    }
}