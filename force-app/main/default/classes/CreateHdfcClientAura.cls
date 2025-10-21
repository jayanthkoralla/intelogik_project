public class CreateHdfcClientAura {
    @AuraEnabled
    public static void createClient(HDFC_Customer_Detail__c client){
        system.debug(client);
        insert client;
    }
}