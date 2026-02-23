trigger CreateCRonContactCreation on Contact(after insert)
{
 if(trigger.isAfter)
 {
  if(trigger.isInsert)
  {
    ContactMasterHandler ConIns = New ContactMasterHandler();
    ConIns.createContactRelationshipByContact(trigger.new);
  }
 }}