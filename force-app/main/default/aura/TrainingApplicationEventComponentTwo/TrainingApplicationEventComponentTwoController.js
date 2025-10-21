({
	eventToFire : function(component, event, helper) {
        console.log("control in comp2");
		var sendMessage = $A.get("e.c:TrainingApplicationEvent");
        
        sendMessage.setParams({
            message:"Message from component Two"
        })
        sendMessage.fire();
	}
})