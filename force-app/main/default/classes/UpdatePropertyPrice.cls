public class UpdatePropertyPrice {
    
    public static void RowHousePropertyPriceUpdate(list<Property__c> NewpropertyValues,map<id,Property__c> OldpropertyValues){
        system.debug(OldpropertyValues);
        for (Property__c individualProperty : NewpropertyValues ){            
			system.debug('control');
            system.debug(individualProperty.id);
            if(individualProperty.id != null){
				Property__c oldProperty = OldpropertyValues.get(individualProperty.id);
                if(individualProperty.Type__c == 'Row House'){
                    if(oldProperty.price__c != individualProperty.price__c)
                    {
                        individualProperty.price__c = individualProperty.price__c - (individualProperty.price__c*0.05);
                    }
                 }
            }
            else{
                if(individualProperty.Type__c == 'Row House'){
                	individualProperty.price__c = individualProperty.price__c - (individualProperty.price__c*0.05);
                }
            }            
         }
    }

}