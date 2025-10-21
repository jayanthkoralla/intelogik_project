trigger RestrictAccountDeletion on Account (before delete) {
    if(Trigger.isBefore && Trigger.isDelete){
        CheckAccountStatus.checkExistingOpportunities(Trigger.oldMap);
    }
}