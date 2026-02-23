({
    doInit : function(component, event, helper) {
        var action=component.get("c.getLead");
        action.setCallback(this,function(res) {
           
            var test=res.getState();
            var record=res.getReturnValue();
            if(record!=""){
                if(test=="SUCCESS"){
                    component.set("v.Lead",record);
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action);
    },
    searchcompany : function(component, event, helper) {
        component.set("v.FirstName","")
        var myLabel = component.find("txtget").get("v.value");
        var action=component.get("c.getLeadOnSearch");debugger;
        action.setParams({
            search:myLabel,
        });
        action.setCallback(this,function(res) {
            var test=res.getState();
            var x=res.getReturnValue();
            if(x!=""){
                if(test=="SUCCESS"){
                    component.set("v.Lead",x);
                }
            }
            else{component.set("v.Lead",x);}
        } );
        $A.enqueueAction(action);
    },
    masterrec : function(component, event, helper) {
        var checkvalue = component.find("master");
        
        var resetCheckboxValue  = false; 
         for (var i = 0; i < checkvalue.length; i++) {
            if (checkvalue[i].get("v.value") == true) {
                event.getSource().set("v.value",true);
                checkvalue[i].set('v.value', resetCheckboxValue);
                event.getSource().set("v.value",true);
            }
            else
            {
            }
        }
        var index=event.getSource().get("v.name");
        var check=checkvalue[index].get("v.value");
        if(!check){
            event.getSource().set("v.value",false);
        }
        else{
            event.getSource().set("v.value",true);
        }
     },
    handleSelectAllContact :function(component, event, helper) {
        var checkvalue = component.find("checkContact1");
        var resetCheckboxValue  = false;      
        for (var i = 0; i < checkvalue.length; i++) {
            if (checkvalue[i].get("v.value") == true) {
                event.getSource().set("v.value",true);
                checkvalue[i].set('v.value', resetCheckboxValue);
                event.getSource().set("v.value",true);
                component.set("v.FirstName",event.getSource().get("v.text"));
            }
            else
            {
            }
        }
        var index=event.getSource().get("v.name");
        var check=checkvalue[index].get("v.value");
        if(!check){
            event.getSource().set("v.value",false);
            component.set("v.FirstName","")
        }
        else{
            event.getSource().set("v.value",true);
        }
    },
    Lastname :function(component, event, helper) {
        var checkvalue = component.find("checkContact");
        var resetCheckboxValue  = false;      
            for (var i = 0; i < checkvalue.length; i++) {
                if (checkvalue[i].get("v.value") == true) {
                    checkvalue[i].set('v.value', resetCheckboxValue);
                    event.getSource().set("v.value",true);
                    component.set("v.LastName",event.getSource().get("v.text"));
                }
            }
        var index=event.getSource().get("v.name");
        var check=checkvalue[index].get("v.value");
        if(!check){
            event.getSource().set("v.value",false);
            component.set("v.LastName","")
        }
        else{
            event.getSource().set("v.value",true);
        }
    },
    Company :function(component, event, helper) {
        var existingRecords = component.get("v.Lead");
        var checkvalue = component.find("checkContact2");
        var resetCheckboxValue  = false;      
            for (var i = 0; i < checkvalue.length; i++) {
                if (checkvalue[i].get("v.value") == true) {
                    var index=event.getSource().get("v.name");
                    checkvalue[i].set('v.value', resetCheckboxValue);
                    event.getSource().set("v.value",true);
                    component.set("v.Company",event.getSource().get("v.text"));
                    component.set("v.Email",existingRecords[index].Email);
                }
            }
       var index=event.getSource().get("v.name");
        var check=checkvalue[index].get("v.value");
        if(!check){
            event.getSource().set("v.value",false);
             component.set("v.Email","");
            component.set("v.Company","");
        }
        else{
            event.getSource().set("v.value",true);
        }
    },
    Phone :function(component, event, helper) {
        var existingRecords = component.get("v.Lead");
        var checkvalue = component.find("checkContact3");
        var resetCheckboxValue  = false;      
            for (var i = 0; i < checkvalue.length; i++) {
                if (checkvalue[i].get("v.value") == true) {
                    var index=event.getSource().get("v.name");
                    checkvalue[i].set('v.value', resetCheckboxValue);
                    event.getSource().set("v.value",true);
                    component.set("v.Phone",event.getSource().get("v.text"));
                    component.set("v.Street",existingRecords[index].Street);
                    component.set("v.City",existingRecords[index].City);
                }
            }
        var index=event.getSource().get("v.name");
        var check=checkvalue[index].get("v.value");
        if(!check){
            event.getSource().set("v.value",false);
            component.set("v.Street","");
            component.set("v.City","");
            component.set("v.Phone","");
        }
        else{
            event.getSource().set("v.value",true);
        }
    },
})