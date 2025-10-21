public class ReceiveContactsFromAccountRecord {
    @AuraEnabled public Integer id { get; set; }
    @AuraEnabled public String label { get; set; }
    @AuraEnabled public String value { get; set; }
	@AuraEnabled public String email { get; set; }
	

    public ReceiveContactsFromAccountRecord(Integer id, String label, String value) {
        this.id = id;
        this.label = label;
        this.value = value;        
		this.email = email;   
    }

    public ReceiveContactsFromAccountRecord() {
        // Default constructor
    }

    @AuraEnabled
    public static String getContacts(List<ReceiveContactsFromAccountRecord> contacts,String recordId) {
		
		list<Contact> contactsToSave = new list<Contact>();

        System.debug('Contacts: ' + JSON.serialize(contacts));
		System.debug(contacts);
        
        for (ReceiveContactsFromAccountRecord contact : contacts) {
			Contact individualContact = new Contact();
			individualContact.AccountId = recordId;
			individualContact.LastName = contact.value;
			individualContact.Email = contact.email;
			contactsToSave.add(individualContact);
            System.debug('id: ' + contact.id);
            System.debug('label: ' + contact.label);
            System.debug('value: ' + contact.value);
			System.debug('email: ' + contact.email);
        }
		insert contactsToSave;
        return 'Contacts processed successfully';
    }
}