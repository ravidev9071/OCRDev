trigger createOppxyz on Account (after insert) {

    if(trigger.isInsert)
    {
        System.debug('hello');
    for(Account acc: trigger.new)
    {
       contact con=new contact();
        con.lastname='aaaaaaaaaa';
        con.AccountId=acc.Id;
        insert con;
        
        }
        
    }
    }