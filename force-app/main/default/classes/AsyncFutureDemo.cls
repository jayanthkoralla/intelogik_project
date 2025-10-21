public class AsyncFutureDemo {
    public static void method1()
    {
        System.debug('method1');
    }
    
    @future
    public static void method2()
    {
        for (Integer i =0; i<=10 ;i++){
	        System.debug('method2   '+ i );
        }
    }
    @future
    public static void method3()
    {
        for (Integer i =0; i<=10 ;i++){
	        System.debug('method3   '+ i );
        }
    }
    
    public static void runMethod(){
        method1();
        method2();
       	method3();
    }
    
}