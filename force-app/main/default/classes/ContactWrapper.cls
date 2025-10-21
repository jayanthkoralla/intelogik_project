public class ContactWrapper {
	@AuraEnabled public Integer id;
    @AuraEnabled public String label;
    @AuraEnabled public String value;  
	
	 // No-arg constructor
    public ContactWrapper() {		
		system.debug('defaults constructor');
	}
	public ContactWrapper(Integer id,String label, String value){
		system.debug('coming here in constructor');
		this.id = id;
		this.label = label;
		this.value = value;		
		system.debug('coming here in constructor end');
	}

}