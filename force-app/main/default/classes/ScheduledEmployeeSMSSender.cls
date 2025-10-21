//schedule this class using the following line
//System.schedule('Safe Future Job', '0 25 11 8 6 ? 2025', new ScheduledEmployeeSMSSender());

global class ScheduledEmployeeSMSSender implements Schedulable,Database.AllowsCallouts {
    global void execute(SchedulableContext sc) {
        // Query Employee__c records that have a Mobile__c value
        List<Employee__c> employees = [
            SELECT Id, Mobile__c
            FROM Employee__c
            WHERE Mobile__c != null
        ];

        // Loop through each and send SMS
        for (Employee__c emp : employees) {
            try {
                TwilioSMSService.sendSMS(emp.Id, 'Payment Reminder from Apex!');                
            } catch (Exception e) {
                System.debug('Failed to send SMS to ' + emp.Mobile__c + ': ' + e.getMessage());
            }
        }
    }
}