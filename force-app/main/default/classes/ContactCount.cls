public class ContactCount{
	
	public static void getNumberOfContacts(list<Account> accounts){
	//public static void getNumberOfContacts(){

		Set<Id> accountIds = new Set<Id>();

		for(Account individualAccount : accounts){
			accountIds.add(individualAccount.id);	
		}

		list<AggregateResult> contacts = new list<AggregateResult>();

		contacts = [Select accountId,count(Id) numOfContacts from Contact where Account.id in :accountIds group by accountid ];
		//contacts = [Select accountId,count(Id) numOfContacts from Contact group by accountid ];
        
        System.debug(contacts);
        map<Id,Integer> AggregateResultMap = new map<Id,Integer>();
        for (AggregateResult indAggregateResult : contacts){
            Id accId = (Id) indAggregateResult.get('AccountId');
            Integer numOfContacts = (Integer) indAggregateResult.get('numOfContacts');
            
            AggregateResultMap.put(accId,numOfContacts);
            
            
        }
        System.debug(AggregateResultMap);
        
       for(Account individualAccount : accounts){
			individualAccount.numOfContacts__c = AggregateResultMap.get(individualAccount.id);
		}
					
	}

}