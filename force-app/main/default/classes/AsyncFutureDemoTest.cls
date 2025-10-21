@isTest
public class AsyncFutureDemoTest {
	@isTest
    static void vaidateMethod1(){
        list<Account> acc = [select name from account where name ='Western Digital'];
        System.debug(acc);
        Test.startTest();
        
        AsyncFutureDemo.runMethod();
        
        Test.stopTest();
    }
}