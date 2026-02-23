({
	 /*doInit : function(component, event, helper) {
       var accid='0012v00002qEavOAAS';
        var FName='Ravi';
        var LName='Kumar';
        component.set("v.id",accid);
        component.set("v.fname",FName);
        component.set("v.lname",LName);
        
        var id=component.find("myid");
        id.TestMethod(accid,FName,LName);
    }*/
   /* handleComponentEvent:function(component, event, helper) {
        var id = event.getParam("Id");
        component.set("v.id",id);
        alert("ID from child cmp:::"+id)
    }*/
    doInit : function(component, event, helper) {
        debugger;
        var accid='0012v00002qEavOAAS';
        //  var cmpEvent = component.getEvent("cmpEvent");
        var cmpEvent = $A.get("e.c:myevent");
        
        cmpEvent.setParams({"Id" : accid}); 
        cmpEvent.fire();
        
    }
    
})