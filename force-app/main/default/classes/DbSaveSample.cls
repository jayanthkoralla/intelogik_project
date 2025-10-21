public class DbSaveSample {
    public static void testCode(){
        list <Id> failedIds  = new list<Id>();
        list<Account> accounts = [select id from Account where id in ('001dM00002HoXB1QAN','001dM00002HlFLqQAN')];
        //System.debug(accounts);
        for(Account acc : accounts ){
            if(acc.Id == '001dM00002HoXB1QAN')
            	acc.Name = '';
        }
        Database.SaveResult[] results = Database.update(accounts,false);
        //System.debug(results);
        for(Integer i = 0 ; i<results.size(); i++){
            if(!results[i].isSuccess()){
            	failedIds.add(results[i].getId());
            	//System.debug(results[i].getId());
            }
        }
        System.debug(failedIds);
    }
}