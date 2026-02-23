({
    init: function(component) {
        $A.createComponent(
            component.type = component.get("v.componentType"),
            component.attributes = component.get("v.componentAttributes"), 
            function(cmp){
                component.find("holdingPen").set("v.body", [cmp]);
            }
        );
    }
})