({
	create: function(component, event, helper) {
        
        var varClient = component.get("v.client");
        
        
        var action = component.get("c.createClient");
        console.log(action);
        action.setParams({
            client : varClient  
        });
        console.log("control here1");
        action.setCallback(this,function(a){            
            	var state = a.getState();
                    console.log("control here2");
            console.log("state = "+state);
        })
        $A.enqueueAction(action); // Enqueue the action

	}
})