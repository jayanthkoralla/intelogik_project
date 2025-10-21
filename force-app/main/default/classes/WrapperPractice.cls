public class WrapperPractice {
    @AuraEnabled
    public String name;
    @AuraEnabled
    public Integer queueId;
    @AuraEnabled
    public Boolean statusCheck;
    public WrapperPractice(String name, Integer queueId,Boolean statusCheck){
        this.name = name;
        this.queueId = queueId;    
        this.statusCheck = statusCheck;
    }
}