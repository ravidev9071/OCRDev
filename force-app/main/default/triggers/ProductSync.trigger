trigger ProductSync on Product2 (after insert,after update) {
    if(trigger.new[0].WP__c==false){
        if(trigger.IsInsert){
            system.debug('insert');
            WPProductSynce.ProductInsert(trigger.new[0].id);
        }
        if(utility.isFutureUpdate != true){
            if(trigger.isUpdate){
                system.debug('update');
                WPProductSynce.ProductUpdate(trigger.new[0].id);
            }
        }
    }
    else {
        system.debug('last');
         if(utility.isFutureUpdate != true){
             WPProductSynce.uncheck(trigger.new[0].id);
         }
    }
    
}