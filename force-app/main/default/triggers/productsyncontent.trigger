trigger productsyncontent on ContentVersion (after insert) {
    if(trigger.isinsert){
        UploadImage.Insertpubliclink(trigger.new[0].id);
    }
}