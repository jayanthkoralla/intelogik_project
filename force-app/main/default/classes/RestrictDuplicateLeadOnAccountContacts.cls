public class RestrictDuplicateLeadOnAccountContacts {
    public static void restrictDuplicated(){
        list<Lead> incomingLeads = new list<Lead>{
            new Lead(lastName = 'Lead1',Phone ='1234568'),
            new Lead(lastName = 'Lead12',Phone ='123456'),
            new Lead(lastName = 'Lead123',Phone ='1234569'),
            new Lead(lastName = 'Lead124',Phone ='1234569')
        	};
        list<Lead> leadsToInsert = new list<Lead>();
        set<String> newMobileNumbers = new set<String>();
        set<String> existingMobileNumbers = new set<String>();
        for(Lead l :incomingLeads){            			
            newMobileNumbers.add(l.Phone);
        }
        list<Lead> existingLeads = [select id,Phone from Lead where Phone in :newMobileNumbers];
        list<Account> accounts = [select id,Phone from Account where Phone in :newMobileNumbers];
        list<Contact> contacts = [select id,Phone from Contact where Phone in :newMobileNumbers];
        System.debug('Existing Leads');
        System.debug(existingLeads);
        System.debug('Existing accounts');
        System.debug(accounts);
        System.debug('Existing contacts');
        System.debug(contacts);
        
        for(Lead l :existingLeads){
			existingMobileNumbers.add(l.Phone);
        }
        for(Account l :accounts){
			existingMobileNumbers.add(l.Phone);
        }
        for(Contact l :contacts){
			existingMobileNumbers.add(l.Phone);
        }
        
        for(Lead l :incomingLeads){
            
            if(!existingMobileNumbers.contains(l.Phone)){
				leadsToInsert.add(l);
                existingMobileNumbers.add(l.Phone);
            }
            
            
        }
        System.debug(leadsToInsert);
		

    }
}