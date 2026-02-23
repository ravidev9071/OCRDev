trigger lastnamepop on Contact (after insert) {
   
   if(trigger.isinsert)
   {
     for(contact c:[select lastname,firstname,leadsource,owner.name,owner.id from contact where id =:trigger.new])
     {
     
      if(c.leadsource=='other')
      {
       c.OwnerId='0052v00000fc83gAAA';
          update c;
          system.debug('done');
      
      }
   
     }
   
   }
  
}