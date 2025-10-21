public class PaginationDemo {
    @AuraEnabled
    public static list<Job_Position__c> getJobDetails(Integer limitReceived, Integer offSetReceived){
        
        list<Job_Position__c> jobPositions = new list<Job_Position__c>();
		jobPositions = [select id,name from Job_Position__c limit :limitReceived offset :offSetReceived];
        system.debug(jobPositions);
        return jobPositions;
    }
}