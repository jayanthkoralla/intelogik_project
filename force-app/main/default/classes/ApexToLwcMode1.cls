public with sharing class ApexToLwcMode1 {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        List<Account> accounts = new List<Account>();
        accounts = [SELECT Id,Name,BillingAddress,Phone,Website FROM Account];
        return accounts;
    }
}