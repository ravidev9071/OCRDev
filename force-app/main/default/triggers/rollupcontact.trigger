trigger rollupcontact on Contact (before insert,before update,after delete) {
    if(trigger.Isinsert)
    {
        rollupsamclass.roll(trigger.new);
   }
    else if(trigger.isupdate)
    {
      rollupsamclass.up(trigger.new);  
    }
    else if(trigger.isdelete)
    {
      rollupsamclass.condel(trigger.old);  
    }
        
}