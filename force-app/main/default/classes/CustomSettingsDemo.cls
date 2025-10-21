public class CustomSettingsDemo {
    public CustomSettingsDemo(){
        Map<String,Country_Info__c> countries = Country_Info__c.getAll();
        System.debug(countries);
    }
}