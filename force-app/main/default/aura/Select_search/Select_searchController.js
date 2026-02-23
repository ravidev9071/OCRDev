({
  doinit : function(component, event, helper) {
         var action=component.get("c.getAccounts");
        action.setCallback(this,function(res) {
            var test=res.getState();
            var record=res.getReturnValue();
            if(record!=""){
                if(test=="SUCCESS"){
                    component.set("v.Accounts",record);
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action);
    }
})