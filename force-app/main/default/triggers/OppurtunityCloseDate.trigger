trigger OppurtunityCloseDate on Opportunity (before update,before delete) {
    if(Trigger.isUpdate){
        OppurtunityCloseDateUpdate.updateCloseDate(Trigger.new);
    }
    
    Trigger_Control__mdt control = [
        SELECT Is_Active__c 
        FROM Trigger_Control__mdt 
        WHERE Trigger_Name__c = 'OppurtunityCloseDate'
        LIMIT 1
    ];
    
    if(Trigger.isDelete){
        if (!control.Is_Active__c) {
        	return;
    	}
        OppurtunityCloseDateUpdate.preventDelete(Trigger.Old);
    }
}