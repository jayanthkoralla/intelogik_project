public class AccountController {
    @AuraEnabled
    public static list<Account> getAccountRecords(){
        list<Account> allAccounts = [Select Id,Name from Account];
        return allAccounts;
    }
}