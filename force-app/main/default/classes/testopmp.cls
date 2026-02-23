public class testopmp {
    public static void test1(List<Opportunity> opplist)
    {
        set<id> accid=new set<id>();
        for(Opportunity op :opplist)
        {
           accid.add(op.AccountId);            
        }
       
        List<contact> conlist=[select Id,name from contact where AccountId=:accid];
        system.debug('conlist:::::::'+conlist);
        List<OpportunityContactRole> o=new list<OpportunityContactRole>();
        for(Opportunity op :opplist)
        {
            for(Integer i=0;i<conlist.size();i++)
            {
        OpportunityContactRole ocr=new OpportunityContactRole();
        ocr.OpportunityId=op.id;
        ocr.ContactId=conlist[i].Id;
        ocr.Role='Business User';
            o.add(ocr);
            }
            if(o.size()>0)
            {insert o;}
           }
    }
}