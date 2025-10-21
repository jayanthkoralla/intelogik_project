trigger SkillNameAdd on Skill__c (before insert) {
    if (!ConfigDetails.isSkillTriggerExecuted){
		SkillName.addSkillName(Trigger.New); 
        
        ConfigDetails.isSkillTriggerExecuted = false;
    }
    else{
        System.debug('Not getting into trigger');
    }
}