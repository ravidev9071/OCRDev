public class maptstex {
    public static void add()
    {
        map<Integer,String> mapex=new map<Integer,String>();
        
        mapex.put(1, 'Ravi kumar');
        mapex.put(2, 'Ajay kumar');
        mapex.put(3, 'Ankit kumar');
        mapex.put(4, 'Rohit kumar');
        
       //mapex.ContainKey(1);   
      if(mapex.containsKey(6))
      {  system.debug('if');
          system.debug(mapex.keyset());
              
      }
        else
        { system.debug('else');
           system.debug(mapex.values()); 
        }
        
    }
}