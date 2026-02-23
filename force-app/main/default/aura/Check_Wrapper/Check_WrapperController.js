({
    doInit : function(component, event, helper) {
        var spinner = component.find("spinner");
        $A.util.removeClass(spinner, "slds-hide");
        
        var action = component.get('c.getAcc');
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result=response.getReturnValue();
                     console.log(result)
                component.set('v.Account',result);
                $A.util.addClass(spinner, "slds-hide");
            }
        });
        $A.enqueueAction(action);
   }
    
})