({
	fnameevent : function(component, event, helper) {
		var fname=component.find("fname").get("v.value");
        component.set("v.first",fname);
	},
    emailevent: function(component, event, helper) {
		var email=component.find("email").get("v.value");
        component.set("v.email",email);
	},
})