public class customValidationError {
    public customValidationError() {
        try {
            // Example object creation and DML operation
            Deal_Details__c acc = new Deal_Details__c();
            // Uncomment and assign values to fields to trigger validation rules
            // acc.Product_Type__c = 'LED';
            // acc.Price__c = 100;
            
            insert acc;  // This will trigger validation rules
        }
        catch (DmlException e) {
            // Catch the DML exception and extract the error message
            String errorMessage = e.getMessage();
            
            // Extract the part of the error message that contains the fields that failed
            if (errorMessage.contains('Required fields are missing:')) {
                String fieldErrors = errorMessage.substringAfter('Required fields are missing:').trim();
                
                // Remove the square brackets and split the fields by comma
                fieldErrors = fieldErrors.replace('[', '').replace(']', '').trim();
                List<String> fields = fieldErrors.split(',');
                
                // Initialize a list to store formatted error messages
                List<String> formattedErrors = new List<String>();
                
                for (String field : fields) {
                    // Clean up and format each field name
                    formattedErrors.add('Missing field: ' + field.trim());
                }
                
                // Output the formatted errors for debugging
                System.debug('Field Errors: ' + formattedErrors);
            }
            else {
                // Handle other types of DML exceptions here if needed
                System.debug('Other error: ' + e.getMessage());
            }
        }
    }
}