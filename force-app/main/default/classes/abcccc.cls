global class abcccc implements Schedulable {
    global void execute(SchedulableContext ctx) {
        List<Contact> conUpdate=new List<Contact>();
        for(contact con:[select phone from contact]){
            con.Phone='7017795987';
            con.FirstName='Ravi kumar Singh';
            con.Email='ravi907171@gmail.com';
            con.Title='Salesforce Developer';
            con.MobilePhone='9027949776';
            con.Department='IT department';
            con.OtherPhone='9528356363';
            conUpdate.add(con);
        }  
        update conUpdate;
    }
}