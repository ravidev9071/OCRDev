trigger productsyncimage on ContentDocumentLink (after insert) {
    if(trigger.isInsert){
  //  Imagesync.syncimage(trigger.new[1].id);
    }
    
}