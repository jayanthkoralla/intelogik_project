public class Sample {
    @InvocableMethod
    public static list<list<String>> get_names(){
        list<String> names = new list<String>();
        names.add('Jayanth');
        names.add('Koralla');
        System.debug(names);
        list<list<String>> final_names = new list<list<String>>();
        final_names.add(names);
        System.debug(final_names);
        return final_names;        
     }
}