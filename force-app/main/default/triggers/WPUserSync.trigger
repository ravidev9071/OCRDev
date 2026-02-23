trigger WPUserSync on Contact (After insert,After Update) {
    if(trigger.new[0].Api_Record__c==false){
         if(trigger.IsInsert){
            system.debug('insert');
            WPUserSync.UsrSync(trigger.new[0].id);
        }
        if(utility.isFutureUpdate != true){
            system.debug('update');
            if(trigger.IsUpdate){
                WPUserSync.UpdateUsrSync(trigger.new[0].id);
            }
        }
    }
    else{
        if(utility.isFutureUpdate != true){
            system.debug('last');
            if(trigger.isUpdate)
            {WPUserSync.uncheck(trigger.new[0].id);}
        }
    }
}