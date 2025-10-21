trigger checkRoomBlank on Tenant__c (before insert) {
    IsRoomNumberEmpty.checkRoomNumberEmpty(Trigger.new);
}