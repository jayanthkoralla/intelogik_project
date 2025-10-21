public class CalculatorApexClass {
     private static integer Sum;
     private static integer Multiply;
    
    public static integer Add(integer Variable1,integer Variable2){
        Sum = Variable1 + Variable2;
        return (Sum);
    }
    
    public static void Multiply(integer Variable3,integer Variable4){
        Multiply = Variable3 * Variable4;
        System.debug(Multiply);
    }
        
        
}