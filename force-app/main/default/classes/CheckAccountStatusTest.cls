@isTest
public class CheckAccountStatusTest {
    
    @isTest
    static void testDeleteAccountWithOpportunity() {
        Account acc = new Account(Name = 'Account With Opp');
        insert acc;
        
        Opportunity opp = new Opportunity(
            Name = 'Test Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10),
            AccountId = acc.Id
        );
        insert opp;
        
        Test.startTest();
        try {
            delete acc; // should fail
            System.assert(false, 'Expected deletion to fail, but it succeeded.');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Account cannot be deleted'),
                'Expected error message not found');
        }
        Test.stopTest();
    }
    
    @isTest
    static void testDeleteAccountWithoutOpportunity() {
        Account acc = new Account(Name = 'Account Without Opp');
        insert acc;
        
        Test.startTest();
        delete acc; // should succeed
        Test.stopTest();
        
        Account[] results = [SELECT Id, IsDeleted FROM Account WHERE Id = :acc.Id ALL ROWS];
        System.assertEquals(true, results[0].IsDeleted, 'Account should be deleted');
    }
    
    @isTest
    static void testBulkDeleteMixedAccounts() {
        Account acc1 = new Account(Name = 'Account 1 With Opp');
        Account acc2 = new Account(Name = 'Account 2 Without Opp');
        insert new List<Account>{ acc1, acc2 };
        
        Opportunity opp = new Opportunity(
            Name = 'Opp for Acc1',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(5),
            AccountId = acc1.Id
        );
        insert opp;
        
        Test.startTest();
        Database.DeleteResult[] results = Database.delete(
            new List<Account>{ acc1, acc2 }, false // allow partial delete
        );
        Test.stopTest();
        
        System.assertEquals(false, results[0].isSuccess(), 'acc1 delete should fail');
        System.assertEquals(true,  results[1].isSuccess(), 'acc2 delete should succeed');
        
        Account acc1Check = [SELECT Id, IsDeleted FROM Account WHERE Id = :acc1.Id ALL ROWS];
        Account acc2Check = [SELECT Id, IsDeleted FROM Account WHERE Id = :acc2.Id ALL ROWS];
        
        System.assertEquals(false, acc1Check.IsDeleted, 'acc1 should NOT be deleted');
        System.assertEquals(true,  acc2Check.IsDeleted, 'acc2 should be deleted');
    }
}