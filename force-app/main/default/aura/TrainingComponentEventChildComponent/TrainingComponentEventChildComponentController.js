({
	sendMessage : function(component, event, helper) {
        console.log("child controller");
		var compEvent = component.getEvent("sendEvent");
        compEvent.setParams({
            message : "Data from Child Component"
        });
        compEvent.fire();
	}
})