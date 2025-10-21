@isTest
public class OpportunityCloseDateUpdateTest {

    @isTest
    static void testUpdateCloseDate_prospecting() {
        // Arrange
        Opportunity opp = new Opportunity(
            Name = 'Test Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10)
        );
        insert opp;

        // Act
        List<Opportunity> opps = [SELECT Id, StageName, CloseDate FROM Opportunity WHERE Id = :opp.Id];
        Test.startTest();
        OppurtunityCloseDateUpdate.updateCloseDate(opps);
        Test.stopTest();

        // Assert
        System.assertEquals(
            Date.today().addDays(30),
            opps[0].CloseDate,
            'CloseDate should be updated to Today + 30 days for Prospecting stage'
        );
    }

    @isTest
    static void testUpdateCloseDate_closeDateInPast() {
        // Arrange
        Opportunity opp = new Opportunity(
            Name = 'Test Opp Past Date',
            StageName = 'Qualification',
            CloseDate = Date.today().addDays(-5) // Past date
        );
        insert opp;

        // Act
        List<Opportunity> opps = [SELECT Id, StageName, CloseDate FROM Opportunity WHERE Id = :opp.Id];

        // This should trigger addError for CloseDate < Today
        Test.startTest();
        try {
            OppurtunityCloseDateUpdate.updateCloseDate(opps);
            System.assert(false, 'Expected addError for past CloseDate');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('CloseDate Cannot be earlier date'),
                'Expected CloseDate error message');
        }
        Test.stopTest();
    }

    @isTest
    static void testPreventDelete_closedWon() {
        // Arrange
        Opportunity opp = new Opportunity(
            Name = 'Closed Won Opp',
            StageName = 'Closed Won',
            CloseDate = Date.today().addDays(5)
        );
        insert opp;

        // Act
        List<Opportunity> opps = [SELECT Id, StageName, CloseDate FROM Opportunity WHERE Id = :opp.Id];

        Test.startTest();
        try {
            OppurtunityCloseDateUpdate.preventDelete(opps);
            System.assert(false, 'Expected addError for Closed Won delete prevention');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Can\'t delete the closed won opportunity'),
                'Expected Closed Won delete error message');
        }
        Test.stopTest();
    }
}