public class jsonPractice {
    public static void example1(){
        StaticResource st = [select id,name,body from StaticResource where Name=:'JsonFormat1' limit 1];
        System.debug(st.body);
        JsonParser parser = Json.createParser(st.body.tostring());        
    }
}