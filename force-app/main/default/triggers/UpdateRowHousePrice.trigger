trigger UpdateRowHousePrice on Property__c (before insert,before update) {
    
    UpdatePropertyPrice.RowHousePropertyPriceUpdate(Trigger.new,Trigger.oldMap);
    
}