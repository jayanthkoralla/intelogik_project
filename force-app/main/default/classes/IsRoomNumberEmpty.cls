public class IsRoomNumberEmpty {
    public static void checkRoomNumberEmpty(list<Tenant__c> tenants){
        for(Tenant__c indtenant: tenants ){
            if (String.isBlank(indtenant.Room_Number__c)){
                indtenant.Room_Number__c.addError('Room Number cannot be empty.....');
            }
        }
    }
}