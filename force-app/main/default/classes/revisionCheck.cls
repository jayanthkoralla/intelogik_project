public class revisionCheck{
    
	  	public static void displayData()
        {
            try{
    	System.debug(1/0);
  		}
            catch(Exception ex)
   			 {
                 system.debug(ex);
        	system.debug(ex.getMessage());
    		}
    	}
    
}