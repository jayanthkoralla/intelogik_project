public class orgLimitsClass {
    public static void getOrgLimit(){
	Map<String,System.OrgLimit> limitsMap = OrgLimits.getMap();
        for(String indLimit :limitsMap.keyset() ){
            
        
        System.OrgLimit RequestsLimit = limitsMap.get(indLimit);
            if(RequestsLimit.getValue()>0)
        System.debug( RequestsLimit.getName() +'--------'+ RequestsLimit.getValue()+'--------'+RequestsLimit.getLimit());
       }
    }
}