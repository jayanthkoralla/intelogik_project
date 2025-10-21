public class restrictDataEditingForUsers {
    public static void restrictEdit(list<Account> newData){
        System.debug(newData);        
        list<Id> userIds = new list<Id>();
        userIds.add('005dM000007kxp3QAA');
        
        List<Restricted_User__mdt> restrictedUsers = [SELECT User_Id__c FROM Restricted_User__mdt];
        
        System.debug(restrictedUsers);
        Id userId = UserInfo.getUserId();
        System.debug('current user id - '+userId);
        for(Account acc : newData){
            if(userIds.contains(userId)){                
                acc.addError('cannot modify');
            }
        }
        
    }
}