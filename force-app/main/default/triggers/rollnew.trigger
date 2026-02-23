trigger rollnew on Contact (after insert) {
    if(trigger.IsInsert){
       // sum.test(trigger.New);
    }
}