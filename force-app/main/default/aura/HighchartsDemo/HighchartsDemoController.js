({
	doInit : function(component, event, helper) {
		//helper.drawChart(component, helper);       
	},
	afterLoad : function(component, event, helper) {
		if(component.isValid()) {
			component.set("v.isResourcesLoaded", true);
		}
	}
})