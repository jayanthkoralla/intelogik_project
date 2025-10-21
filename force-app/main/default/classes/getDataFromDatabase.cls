public class getDataFromDatabase {
    @AuraEnabled(cacheable=true)
    public static List<String> getTableNames(){
        List<String> objectNames = new List<String>();
        
        // Get all object names
        Map<String, Schema.SObjectType> schemaMap = Schema.getGlobalDescribe();
        
        for (String objName : schemaMap.keySet()) {
            objectNames.add(objName);
        }
        
        System.debug(objectNames);
        
        return objectNames;
    }
	@AuraEnabled(cacheable=true)
    public static List<String> getFieldNames(String objectName) {
        System.debug(objectName);
        List<String> fieldNames = new List<String>();
        
        // Get the object schema
        Schema.DescribeSObjectResult objSchema = Schema.getGlobalDescribe().get(objectName).getDescribe();
        
        // Get all fields
        Map<String, Schema.SObjectField> fieldMap = objSchema.fields.getMap();
        
        for (String fieldName : fieldMap.keySet()) {
            fieldNames.add(fieldName);
        }
        
        System.debug('Field Names: ' + fieldNames);
        return fieldNames;
    }
}