({
    handleClick : function(component, event, helper) {
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "title": "success!",
            type: 'success',
            "message": "Record cancel successfully"
        });
        toastEvent.fire();
        $A.get("e.force:closeQuickAction").fire(); 
    },
    handleSubmit:function(component, event, helper) {
        var createRecordEvent = $A.get("e.force:createRecord");
        createRecordEvent.setParams({
            "entityApiName": "Project__c"
        });
        createRecordEvent.fire(); 
         var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "title": "success!",
            type: 'success',
            "message": "Record Save successfully"
        });
        toastEvent.fire();
    },
    edit:function(component, event, helper) 
    {
        var editRecordEvent = $A.get("e.force:editRecord");
        editRecordEvent.setParams({
            "recordId": component.get("a012v000031BigvAAC")
        });
        editRecordEvent.fire();
        
    }
})