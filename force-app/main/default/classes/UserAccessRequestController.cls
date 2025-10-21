public with sharing class UserAccessRequestController {
    public String reason { get; set; }

    public UserAccessRequestController() {
        reason = '';
    }

    public void submitRequest() {
        Id currentUserId = UserInfo.getUserId();

        // Check if user already submitted a request
        List<User_Access_Request__c> existingRequests = [
            SELECT Id FROM User_Access_Request__c 
            WHERE CreatedById = :currentUserId
            LIMIT 1
        ];

        if (!existingRequests.isEmpty()) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'You have already submitted a request.'));
            return;
        }

        // Insert new access request
        User_Access_Request__c newRequest = new User_Access_Request__c(
            Reason_for_Access__c = reason
        );

        try {
            insert newRequest;
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Your request has been submitted successfully.'));
            reason = ''; // Clear input after successful submission
        } catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error submitting request: ' + e.getMessage()));
        }
    }
}