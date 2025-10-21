public class DeleteRespectiveUserAccount {
	
    public static void DeleteAccount(list<Account> accounts){      
          Id currentUserId = UserInfo.getUserId();
        	
		           
        for(Account acct : accounts){
            
        
            if(acct.OwnerId != currentUserId ){
                acct.addError('Cannot Delete the Other User\'s Record');
            }                
        }
    }
}