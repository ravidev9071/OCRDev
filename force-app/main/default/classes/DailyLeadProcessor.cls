global class DailyLeadProcessor implements Schedulable{
    global void execute(SchedulableContext ctx) {
        list<lead> leadlist=[select id,name,leadsource from lead where leadsource=null limit 200];
        
        for(lead ld:leadlist){
            ld.leadsource='Dreamforce';
           }
        update leadlist;
    }
}