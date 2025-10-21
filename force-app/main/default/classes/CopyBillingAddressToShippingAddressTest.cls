@isTest
public class CopyBillingAddressToShippingAddressTest {

    @isTest
    static void functionA(){
        Account acct = new Account();
        acct.Name = 'TestaddressCopy';
        acct.billingState = 'Telangana';
        acct.billingstreet = 'Mythri';
        acct.billingCity = 'Gun';
        acct.billingcountry = 'Japan';
        acct.billingPostalCode = '524536';
        
        insert acct;
    }
}