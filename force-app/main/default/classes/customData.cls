public class customData {
    public class multiData{
        public  integer num;
    	public  String name;
        public boolean accept;
    }
    public static list<multiData> getData(){
        list<multiData> result = new list<multiData>();
        for(integer i =0 ;i<=10;i++){
        	multiData cls = new multiData();
            cls.num = 10;
            cls.name = 'Jayanth'+i;
            cls.accept = true;
            result.add(cls);
    	}
        return result;
    }
}