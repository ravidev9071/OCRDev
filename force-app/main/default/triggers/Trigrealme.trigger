trigger Trigrealme on Account (after insert,before update) {

    if(trigger.isInsert)
    {
        myreal.add(trigger.new);
    }
    else if(trigger.isBefore&& trigger.isUpdate)
    {
        myreal.update1(trigger.new);
        system.debug('hellot');
    }
}