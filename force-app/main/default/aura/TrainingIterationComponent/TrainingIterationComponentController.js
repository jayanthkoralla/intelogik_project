({
	onLoad : function(component, event, helper) {
		component.set("v.testDisplay", "Welcome");
        var action = component.get("c.getData");
        action.setCallback(this,function(a){
            var getState = a.getState();
            console.log(getState);            
            var result = a.getReturnValue();            
            


			var mapConvertedArray = [];
            for(var key in result){
                
                console.log(key);
                console.log(result[key]);
                mapConvertedArray.push({ key: key, value: result[key] });
				console.log(mapConvertedArray);
                component.set("v.mapFromApex",mapConvertedArray)
            }
            
        
        })
        
        
        
        $A.enqueueAction(action);
	}
})