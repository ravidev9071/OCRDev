trigger Insert_contact on Account (after insert,after update) {
    
    if(trigger.isInsert){
        CreateCon.CreateAcc(trigger.new);
         }
   else if(trigger.isupdate){
        CreateCon.updatecon(trigger.new);
    }
}