public class ContactMasterhandler
{
  public void createContactRelationShipByContact(List<contact> lstCon)
  {
   List<Contact_Relationship__c> conlist = new List<Contact_Relationship__c>(); 

 for(Contact newcon : lstCon)
 {
   if(newcon.Contact_Relationship__c == true)
   {
     Contact_Relationship__c CR = new Contact_Relationship__c();
     CR.Name = newcon.LastName;
     CR.Contact__c = newcon.id;
     ConList.add(CR);
     }
    }
   insert ConList;
  }
}