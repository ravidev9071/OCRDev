trigger mapcase on Case (before insert) {
    
   set<String> email=new set<string>();
   for(Case c :trigger.new)
   {
      email.add(c.SuppliedEmail);
   }
     System.debug('email:::'+email);   

   List<user> usr=[select Id,Name,Email from user where email=:email]; 
         System.debug('usr:::'+usr);   

   map<string,user> mp=new map<string,user>();
    
    for(user u :usr)
    {
        mp.put(u.email, u);
        
    }
 System.debug('mp:::'+mp);   
}