({
	handleEvent : function(component, event, helper) {
        console.log("Parent Controller");
		 var message = event.getParam("message");
        console.log(message);		
        component.set("v.displayMessage",message);
	}
})