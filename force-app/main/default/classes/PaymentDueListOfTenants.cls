public class PaymentDueListOfTenants {
    
    static list<id> tenantIdsFromPayments = new list<id>();
    //static list<id> tenantIdsFromTenants = new list<id>();
    public class FlowInputs{

        @InvocableVariable

        public String month;

        @InvocableVariable

        public String year;

    }
    @invocableMethod
	public static list<list<Tenant__c>> PaymentDetails(List<FlowInputs> request)       
    {
        String month = request[0].month;
        String year = request[0].year;
        //getting payments list for the month and year provided
     	list<Pg_Payment__c> GetPaymentDetails  = [select Tenant_Name__c  from Pg_Payment__c where Month__c = :month and Year__c = :year ];    
        
        for(Pg_Payment__c indPayment : GetPaymentDetails){
            //system.debug(indpayment.Tenant_Name__c);
            tenantIdsFromPayments.add(indpayment.Tenant_Name__c);
        }
        
        system.debug('Tenant ids collected from payments-   ' + tenantIdsFromPayments);
        
      	list<Tenant__c> PendingPaymentTenants = [select name, Room_Number__c from Tenant__c where id not in :tenantIdsFromPayments];
        
        system.debug('Pending payment list - '+PendingPaymentTenants);
       	
        list<list<Tenant__c>> PendingPaymentTenantsList = new list<list<Tenant__c>>();
        PendingPaymentTenantsList.add(PendingPaymentTenants);
        return PendingPaymentTenantsList;
        //Extra ways Tried
        
        
        
        /*
        //converting to set
        set<id> tenantIdsFromPaymentsSet = new set<id>(tenantIdsFromPayments);
        
        //getting all tenants list
        list<Tenant__c> AllTenants = [select id from Tenant__c];
        
        for(Tenant__c indTenant : AllTenants){
            //system.debug(indTenant.id);
            tenantIdsFromTenants.add(indTenant.id);
        }
        
        system.debug('Tenant ids collected from Tenants-   ' + tenantIdsFromTenants);
        
        //converting to set
        set<id> tenantIdsFromTenantsSet = new set<id>(tenantIdsFromTenants);
        
        //Removing Paid Tenants
        tenantIdsFromTenantsSet.removeall(tenantIdsFromPaymentsSet);
        
        //Getting
        
*/
        
        
        
        
        
        //converting to set
     	
        /* 		Using looping 
        for (Pg_Payment__c Tenant_id : GetPaymentDetails){
			list<Tenant__c> GetPendingTenantDetails = [select name,Room_Number__c from Tenant__c where id != :Tenant_id.Tenant_Name__r.id ];
        	system.debug(GetPendingTenantDetails);            
        	//system.debug(Tenant_id.Tenant_Name__r.id);                    	
        }

		*/
    }
}