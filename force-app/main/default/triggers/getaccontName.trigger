trigger getaccontName on Contact (before insert) {

    if(trigger.isBefore&&trigger.isInsert)
    {
       coninfo.con(trigger.new); 
    }
}