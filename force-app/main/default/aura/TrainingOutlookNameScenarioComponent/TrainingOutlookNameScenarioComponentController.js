({
	GetOutlookName : function(component) {
        
        component.set("v.showMessage", true);
        var firstname = component.find("FirstName").get("v.value");
        var lastname = component.find("LastName").get("v.value");
        var OutlookName = lastname + ", " + firstname;
        component.find("outlookName").set("v.value",OutlookName);
        
        
        if(component.find("Age").get("v.value")>=18)
            
            component.set("v.EligibleOrNot",true);
        else
            component.set("v.EligibleOrNot",false);
		
	}
})