trigger UpdateVacanciesInRoom on Tenant__c (after insert,after update) {
    if (Trigger.isAfter && Trigger.isInsert)
        UpdateRoomVacancies.VacanciesUpdate(Trigger.new,null);
    if (Trigger.isAfter && Trigger.isUpdate)
        UpdateRoomVacancies.VacanciesUpdate(Trigger.new,Trigger.old);
}