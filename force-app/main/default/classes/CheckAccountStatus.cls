public class CheckAccountStatus {
    public static void checkExistingOpportunities(Map<Id,Account> accountMap){
        list<Id> triggeredAccountIds = new list<id>(accountMap.keySet());
        system.debug(triggeredAccountIds);
        list<Opportunity> opps = [select accountId from Opportunity where accountId in :triggeredAccountIds];
        System.debug(opps);
        set<Id> restrictedAccountDeletionIds = new set<Id>();
        for(Opportunity opp : opps ){
        	restrictedAccountDeletionIds.add(opp.accountId);
        }
        for(Id accId :accountMap.keySet()){
            if(restrictedAccountDeletionIds.contains(accId)){
                Account acc = accountMap.get(accId);
                acc.addError('Account cannot be deleted as it has associated Opportunities');
            }
        }
    }
}