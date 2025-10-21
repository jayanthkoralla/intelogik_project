({
	test : function(component, event) {
        console.log("control here");
        
        var varStoreID = event.getSource().getLocalId();
        var varStoreName = event.getSource().get("v.name");
        var varIsClicked = component.get("v.isClicked");
        var varnoOfTimesClicked = component.get("v.noOfTimesClicked");
        console.log(varStoreID);
        console.log(varStoreName);
        console.log(varIsClicked);
        
        component.set("v.buttonIdAttr",varStoreID);
        component.set("v.buttonNameAttr",varStoreName);
        component.set("v.isClicked",true);
        component.set("v.noOfTimesClicked",varnoOfTimesClicked+1);
		
	},
    reset : function(component, event) {
        
        var varIsClicked = component.get("v.isClicked");
        var varnoOfTimesClicked = component.get("v.noOfTimesClicked");
        component.set("v.isClicked",false);
        component.set("v.noOfTimesClicked",0);
	}
    
    
})