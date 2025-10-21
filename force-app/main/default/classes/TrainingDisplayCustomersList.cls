public class TrainingDisplayCustomersList {
	@AuraEnabled
    public static list<Account> getCustomerList(){
        return new list<Account>([select name,type,phone from account]);
    }
}