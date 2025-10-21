public class TrainingIteration {
    @AuraEnabled
    public static Map<String,list<String>> getData(){
        
        list<String> fruits = new list<String>{'Apple','Banana'};
        list<String> vegetables = new list<String>{'Tomato','Onion'};
        //Map<String,list<String>> mapToSend = new Map<String,list<String>{'Fruits':fruits,'Vegetables':vegetables};
        Map<String,list<String>> mapToSend = new Map<String,list<String>>();
        mapToSend.put('Fruits',fruits);//
        mapToSend.put('Vegetables',vegetables);
        return mapToSend;
    }
}