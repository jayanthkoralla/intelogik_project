public class SendAccountData {
	@AuraEnabled (cacheable=true)   
    public static list<Account> getAccountData(){
        list<Account> accounts = [select id,Name from Account];
        //System.debug(accounts);
        Integer accountsCount = (Integer)[select count() from Account];
        //System.debug(accountsCount);
        AggregateResult[] results = [SELECT COUNT(Id) total FROM Account];
		//System.debug((Integer)results[0].get('total'));
        List<AggregateResult> groupedContacts  = [Select count(id),AccountId from contact group by AccountId];
        System.debug(groupedContacts);
        for(AggregateResult ar : groupedContacts){
            System.debug(ar.get('expr0'));
        }
        
        return accounts;
        
    }

}