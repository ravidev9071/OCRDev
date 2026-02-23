public class MyMapController {
    @AuraEnabled
    public static map<String,String> getMyMap(){
        Map<String,String> Mymap = new Map<String,String>();
        Mymap.put('key1','Apple');
        Mymap.put('key2','Mango');
        Mymap.put('k3','ravi');
        System.debug('Map:::'+Mymap);
        return Mymap;
    }
}