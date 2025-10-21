@isTest
public class DeleteRespectiveUserAccountTest {
    @isTest
    public static void SameUser(){
        
        Account acct = new Account();
        acct.name = 'Test1 from test class';
        acct.OwnerId = UserInfo.getUserId();
         	
        insert acct;
        
        delete acct;
    }
    @isTest
    public static void DifferentUser(){
         
        Account acct = new Account();
        acct.name = 'Test1 from test class';
        acct.OwnerId = '005dM000008vf17QAA';
         	
        insert acct;
        
        delete acct;
    }
}