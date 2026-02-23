({
    selectRecord : function(component, event, helper){      
        var getSelectRecord = component.get("v.oRecord");
        alert(JSON.stringify(getSelectRecord.Name));
        var compEvent = component.getEvent("oSelectedRecordEvent");
        compEvent.setParams({"recordByEvent" : getSelectRecord });  
        compEvent.fire();
    },
})