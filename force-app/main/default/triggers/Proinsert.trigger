trigger Proinsert on Product2 (after insert) {

    if(trigger.isInsert)
    {
        TriggEx.tri(trigger.new);
    }
    
}