public class getEmployeesFromApex {
    @AuraEnabled(cacheable = true)
    public static list<Employee__c> getEmployeesList(){
        list<Employee__c> employeesList = new list<Employee__c>();
        employeesList = [select Name from Employee__c];
        return employeesList;
    }
}