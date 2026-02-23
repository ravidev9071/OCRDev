@isTest
private class AnimalLocatorTest {
    @isTest static void AnimalLocatorMock() {
        system.Test.startTest();
        system.Test.setMock(HttpCalloutMock.class,new AnimalLocatorMock());
        system.Test.stopTest();
        String actual = AnimalLocator.getAnimalNameById(1);
        String expected = 'chicken';
        System.assertEquals(actual, expected);
    }
}