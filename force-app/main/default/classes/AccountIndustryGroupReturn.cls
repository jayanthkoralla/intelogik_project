public class AccountIndustryGroupReturn {
    public static Map<String,Integer> getIndustryAccountCount(){
        list<Account> accounts= [select id,industry from account];   
        Map<String,Integer> resultMap = new Map<String,Integer>();
        //system.debug(accounts);
        for(Account account : accounts){
            if(account.Industry!=null){
                if(!resultMap.keySet().contains(account.Industry)){
                    resultMap.put(account.Industry,0);
                }
                resultMap.put(account.Industry,resultMap.get(account.Industry)+1);
               //System.debug(resultMap.get(account.Industry));
           }
           
        }
        //system.debug(resultMap);
        return resultMap;
    }
}