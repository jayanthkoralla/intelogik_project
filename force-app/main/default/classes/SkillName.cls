public class SkillName {
    public static void addSkillName(list<Skill__c> skills){        
        for(Skill__c skill : skills){
            //System.debug(skill.Skill_Name__c);
            skill.Skill_Name__c = 'Sample - '+skill.Skill_Name__c;
        }
        
    }
}