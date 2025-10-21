public class CopyBillingAddressToShippingAddress {
	
    public static void CopyBillingAddress(list<Account> accounts){
        system.debug('Accounts - '+ accounts);
        for(Account acct : accounts){
            acct.ShippingState = acct.BillingState;
            acct.shippingstreet = acct.BillingStreet;
            acct.ShippingCity = acct.BillingCity;
            acct.shippingcountry = acct.BillingCountry;
            acct.ShippingPostalCode = acct.BillingPostalCode;
            System.debug(acct.BillingCity);
        }
    }
}