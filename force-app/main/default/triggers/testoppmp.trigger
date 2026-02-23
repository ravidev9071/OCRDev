trigger testoppmp on Opportunity (after insert) {
    
  if(trigger.isInsert)
  {
    testopmp.test1(trigger.new);
    
  }
}