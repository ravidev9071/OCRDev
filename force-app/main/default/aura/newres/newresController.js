({
    afterScriptsLoaded  : function(component,event,helper)
    { 
        
        helper.helperMethod(component,event,helper);
        
        window.addEventListener('resize', $A.getCallback(function(){
            
            if(component.isValid()) {
                helper.helperMethod(component,event,helper);
            } 
            
        }));
        
    },
    /*doInit:function(component, event, helper) {
            window.addEventListener('resize', $A.getCallback(function(){
                if(component.isValid()) {
                    component.set("v.truthy",false);
                }
            }));

        
    }*/
})