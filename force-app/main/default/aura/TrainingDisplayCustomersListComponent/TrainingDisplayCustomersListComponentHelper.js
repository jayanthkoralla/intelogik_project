({
	helperMethod : function(component) {
		var action = component.get("c.getCustomerList");
        console.log(action);
        
        action.setCallback(this,function(a){
            var state = a.getState();
            console.log("state = "+ state);
            
            var records = a.getReturnValue();
            console.log(records);
             component.set("v.customers", a.getReturnValue());
        }) 
        $A.enqueueAction(action);
	}
})