public class componentInteractionAccountsDetails {
	@AuraEnabled
    public static List<Account> getAccountDetails(){
        List<Account> listOfAccounts = [Select Name,Phone from Account];
        return listOfAccounts;
    }
}