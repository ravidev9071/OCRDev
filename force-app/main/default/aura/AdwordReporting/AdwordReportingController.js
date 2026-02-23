({
    doInit : function(component, event, helper) {
        var spinner = component.find("spinner");
        // $A.util.removeClass(spinner, "slds-hide");	
        
        var action=component.get("c.getAccount");
        action.setCallback(this,function(res) {
            var test=res.getState();
            var x=res.getReturnValue();
            if(x!=""){
                if(test=="SUCCESS"){
                    $A.util.addClass(spinner, "slds-hide");
                    component.set("v.account",x);
                    component.set("v.truthy",false);
                    window.setTimeout(
    $A.getCallback(function() {
                    for(var i = 0; i < x.length; i++) {
                        var recordId=x[i].Id;
                        // alert(recordId)
                        var action1=component.get("c.getAccountwithPhonedetails");
                        action1.setParams({  Id :recordId });
                        action1.setCallback(this,function(res) {
                            var test=res.getState();
                            var back=res.getReturnValue();
                            //alert('data in secord method:::'+back.Phone);
                            if(back!=""){
                                if(test=="SUCCESS"){
                                    // component.set("v.account",back);
                                    component.set("v.rks",'9719901028');
                                    component.set("v.truthy",false);
                                    //alert(x.Phone)
                                    console.log('test:::'+back.Rating)
                                    $A.util.addClass(spinner, "slds-hide");
                                    
                                    //component.set("v.Rating",x.Rating);
                                    //component.set("v.NumberOfEmployees",x.NumberOfEmployees);
                                }
                            }
                            else{alert("Record Not Available");}
                        } );
                        $A.enqueueAction(action1);
                    }
        }), 5000
);
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action);
        
        // var recordId='0012v00002yjfE8AAI';
        //for(var i=0;i<2;i++){
        //    helper.helperMethod(component,recordId);
        //    alert('Test Loop');
        //  }
    }
    
    ,
    searchcompany : function(component, event, helper) {
        var myLabel = component.find("txtget").get("v.value");
        var action=component.get("c.getAccountOnSearch");
        action.setParams({
            search:myLabel,
        });
        action.setCallback(this,function(res) {
            var test=res.getState();
            var x=res.getReturnValue();
            if(x!=""){
                if(test=="SUCCESS"){
                    component.set("v.account",x);
                }
            }
            else{component.set("v.account",x);}
        } );
        $A.enqueueAction(action);
    },
    sub : function(component, event, helper) {
        component.set("v.Test",false);
    },
    add : function(component, event, helper) {
        
        
        component.set("v.Test",true);
        var selectedItem = event.currentTarget;
        var existingRecords = component.get("v.account");
        var index = selectedItem.dataset.record;
        component.set("v.Test1",index);
        var validRecords = [];
         var Id = [];
        for(var i = 0; i < 1; i++) {
            if(existingRecords[i].Name != "") {
                validRecords.push(existingRecords[index].Name);
                 Id.push(existingRecords[index].Id);
                component.set("v.Id",existingRecords[index].Id);
            }
        }
        var id=Id[0];
        
        var action=component.get("c.getAccountwithPhonedetails");
        action.setParams({  Id : id  });
        action.setCallback(this,function(res) {
            var test=res.getState();
            var x=res.getReturnValue();
            console.log(x)
            if(x!=""){
                if(test=="SUCCESS"){
                    component.set("v.Phone",x.Phone);
                    component.set("v.Rating",x.Rating);
                    component.set("v.NumberOfEmployees",x.NumberOfEmployees);
                    // component.set("v.account",x);
                    // $A.util.addClass(spinner, "slds-hide");
                    //$A.util.addClass(spinner1, "slds-hide");
                    // $A.util.addClass(spinner2, "slds-hide");
                    var spinner = component.find("spinner");
                    var spinner1 = component.find("spinner1");
                    var spinner2 = component.find("spinner2");
                    $A.util.addClass(spinner, "slds-hide");
                    $A.util.addClass(spinner1, "slds-hide");
                    $A.util.addClass(spinner2, "slds-hide");
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action);
        var a=validRecords[0];
        var action1=component.get("c.getContact");
        action1.setParams({  name : a  });
        action1.setCallback(this,function(res) {
            var test=res.getState();
            var x1=res.getReturnValue();
            if(x1!=""){
                if(test=="SUCCESS"){
                    component.set("v.contact",x1);
                }
            }
            else{alert("No Contact List here"); 
                 component.set("v.Test",false);
                }
        } );
        $A.enqueueAction(action1);
      
    },
    onChange : function(component, event, helper) {
        var selectedValue=  component.find("select").get("v.value");
        alert(selectedValue);
        console.log(selectedValue);
    }
    
})