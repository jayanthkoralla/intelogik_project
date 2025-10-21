({
	getDetails : function(component) {
		var enteredText = component.find("textInput").get("v.value");
        component.find("textOutput").set("v.value",enteredText);
        
	}
})