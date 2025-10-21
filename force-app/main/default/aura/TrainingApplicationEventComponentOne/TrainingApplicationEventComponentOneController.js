({
	getData : function(component, event, helper) {
        console.log("control  here");
        var receivedData = event.getParam("message");
        component.set("v.receivedMessage",receivedData);
		
	}
})