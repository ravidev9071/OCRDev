trigger Accupdate on Account (after insert) {

     if(trigger.IsInsert){
        T1.T2(trigger.new[0].id);
    }
    
}