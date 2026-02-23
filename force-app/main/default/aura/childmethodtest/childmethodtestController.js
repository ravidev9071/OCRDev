({
    /* doClick : function(component, event, helper) {
   var args = event.getParam("arguments");
        var check = args.childid;
        var fname=args.firstname;
        var lname=args.lastname;
        component.set("v.childid",check);
        alert(check+' '+fname+' '+lname);
    }*/
    /*doInit : function(component, event, helper) {
        var accid='0012v00002qEavOAAS';
        //  var cmpEvent = component.getEvent("cmpEvent");
        var cmpEvent = $A.get("e.c:myevent");
        
        cmpEvent.setParams({"Id" : accid}); 
        cmpEvent.fire();
        
    }*/
    handleComponentEvent:function(component, event, helper) {
        var id = event.getParam("Id");
        component.set("v.id",id);
        alert("ID from child cmp:::"+id)
    }
    
})