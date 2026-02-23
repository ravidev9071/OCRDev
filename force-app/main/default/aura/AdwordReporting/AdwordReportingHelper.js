({
    helperMethod : function(component,recordId) {
        // alert('Loop Test:'+recordId);
        var action1=component.get("c.getAccountwithPhonedetails");
        action1.setParams({  Id : recordId});
        action1.setCallback(this,function(res) {
            var test=res.getState();
            var x=res.getReturnValue();
            
            if(x!=""){
                if(test=="SUCCESS"){
                    component.set("v.LoopTest",x);
                    component.set("v.Phone",x.Phone);
                    component.set("v.Rating",x.Rating);
                    component.set("v.NumberOfEmployees",x.NumberOfEmployees);
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action1);
    }
})