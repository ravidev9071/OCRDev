public class testfuturecls {
    public static void test(){
    system.debug('without future');
    }
    @future
    public static void testfu(){
    system.debug(' future');
    }
}