trigger Addcategoriesproduct on webkul_wws__Product_Category_Mapping__c (after insert) {
    if(trigger.IsInsert){
        AddCategoiresOnproduct.AddCategoriesOnProduct(trigger.new[0].id);
    }
}