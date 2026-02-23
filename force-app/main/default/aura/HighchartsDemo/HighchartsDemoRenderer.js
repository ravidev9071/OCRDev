({
	afterRender: function(component, helper) {
		this.superAfterRender();
	},
	rerender: function(component, helper) {
		this.superRerender(); 	
		helper.drawChart(component, helper);
	}
})