public class usingWrapperPracticeClass {
    @AuraEnabled
    public static WrapperPractice returnDifferentData(String name, Integer queueId,Boolean statusCheck){
        WrapperPractice result = new WrapperPractice(name,queueId,statusCheck);
        system.debug('result = '+ result);
        return result;
    }
}