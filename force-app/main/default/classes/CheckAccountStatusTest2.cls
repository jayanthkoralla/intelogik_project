@isTest
public class CheckAccountStatusTest2 {
	
    @isTest
    Public static void accountsWithoutOpportunities(){
        Account acc = new Account();
        acc.Name = 'Test Account';
        insert acc;
        
        delete acc;
    }
    @isTest
    Public static void accountsWithOpportunities(){
        try{
        Account acc = new Account();
        acc.Name = 'Test Account';
        insert acc;
        
        Opportunity opp = new Opportunity();
        opp.Name = 'Test Opportunity';
        opp.AccountId = acc.id;
            opp.StageName = 'Prospecting'; // Required field
            opp.CloseDate = Date.today().addDays(30); // Required field
        insert opp;
        
        delete acc;
            
        System.assert(false,'Account cannot be deleted as it has associated Opportunities');
        }
        catch (DmlException e) {
            // Assert that the error message contains the expected text
            System.assert(e.getMessage().contains('Account cannot be deleted as it has associated Opportunities'));
        }
        
        
    }
}