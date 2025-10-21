public class SendDataToLWC {
    public static wrapper sendDataToFe(){
        Account acc = [select name from Account limit 1];
        Lead lead1 = [select lastName from Lead limit 1];
        wrapper wrap = new wrapper();
        wrap.acc = acc;
        wrap.lead1 = lead1;
        System.debug(wrap);
        return wrap;
    }
}