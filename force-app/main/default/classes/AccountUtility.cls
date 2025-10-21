public class AccountUtility {
    public static List<Account> getAccountsList(){
        List<Account> accounts = [select Id,Name from Account];
        return accounts;
    }
    public static List<String> getAllAccountNames(){
        List<Account> accounts = getAccountsList();
        
        List<String> accountNames = new List<String>();
        for(Account acc : accounts){
            accountNames.add(acc.Name);
        }
        
        return accountNames;
    }
    public static Map<Id,String> getAccountIdNameMap(){
        List<Account> accounts = getAccountsList();
        
        Map<Id,String> accountMap = new Map<Id,String>();
        for(Account acc : accounts){
            accountMap.put(acc.Id,acc.Name);
        }
        return accountMap;
    }
}