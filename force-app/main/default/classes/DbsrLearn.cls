public class DbsrLearn {
    public static void learn(){
        
        list<Account> accounts = new list<Account>();
        Account acc = new Account();
        acc.Name = 'Jayanth';
        
        Account acc1 = new Account();
        accounts.add(acc);
        accounts.add(acc1);
        list<Database.SaveResult> results = new list<Database.SaveResult>();
        results = Database.insert(accounts,false);
        System.debug(results);
        list<id> processedIds = new list<id>();
        for (Database.SaveResult result : results){
            System.debug(result.getId());            
            
             System.debug(result.isSuccess());
            if(result.isSuccess() == true){
                processedIds.add(result.getId());
            }
        }
    }
}