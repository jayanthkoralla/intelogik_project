public class calculator {
    public Integer a { get; set; }
    public Integer b { get; set; }
    public Integer result { get; set; }
    public void makeAddition(){
        
         result = a+b;
    }
    public void makeSubtraction(){
        
         result = a-b;
    }
    public void makeMultiplication(){
        
         result = a*b;
    }
    public void makeDivision(){
        
         result = a/b;
    }
}