trigger AddCategories on webkul_wws__woo_commerce_categories__c (after insert,after Update) {
    if(trigger.new[0].WP__c==false){
        if(trigger.IsInsert){
            //CategoriesSync.Createcategories(trigger.new[0].id);
            CategoriesSync.customendpoints(trigger.new[0].id);
        }
        if(utility.isFutureUpdate != true){
            if(trigger.IsUpdate){
                CategoriesSync.Updatecategories(trigger.new[0].id);
            }
        }
    }
    else{
        if(utility.isFutureUpdate != true){
            CategoriesSync.uncheck(trigger.new[0].Id);
        }
    }
}