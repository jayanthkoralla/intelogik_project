public class UpdateRoomVacancies {
	public static void VacanciesUpdate(list<Tenant__c> newtenants,list<Tenant__c> oldtenants)
    {
        set<id> newroomIds = new set<id>();
        for (Tenant__c indTenant : newtenants){
            newroomIds.add(indTenant.Room_Number__c);                                  
        }          
        System.debug(newroomIds);
        
        list<Room__c> roomsToDecrementVacancies = new list<Room__c>();
        roomsToDecrementVacancies = [select id,vacancies__c, Name from room__c where id in :newroomIds];
        system.debug(roomsToDecrementVacancies);
        for (Room__c indRoom : roomsToDecrementVacancies){
            system.debug('indRoom.vacancies__c - '+indRoom.vacancies__c);
            if(indRoom.vacancies__c > 0 ){
                indRoom.vacancies__c = indRoom.vacancies__c - 1;
                system.debug('vacancies Reduced - '+ indRoom.vacancies__c);
                update indRoom;
            }
        	else{
            	indRoom.addError('Room is Full. Please change the Room');
        	}
        }
            
    }
    
}