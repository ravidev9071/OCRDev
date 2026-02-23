({
    doInit: function(component,event,helper) {
        var getInputkeyWord = '';
        // helper.searchHelper(component,event,getInputkeyWord);
        var action = component.get("c.fetchLookUpValues");
        action.setParams({
            'searchKeyWord': getInputkeyWord,
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var storeResponse = response.getReturnValue();
                component.set("v.listOfSearchRecords", storeResponse);
                for(var i = 0; i < 1; i++){
                    // alert(JSON.stringify(storeResponse[0].Id))
                    //alert(JSON.stringify(storeResponse[0].Id))
                    component.set("v.ravi", storeResponse[0].Name);
                }
            }
        });
        $A.enqueueAction(action);
        var getInputkeyWord ='';
        helper.searchHelper(component,event,getInputkeyWord);
    },
    onfocus : function(component,event,helper){
        var forOpen = component.find("searchRes");
        $A.util.addClass(forOpen, 'slds-is-open');
        $A.util.removeClass(forOpen, 'slds-is-close');
        var getInputkeyWord = '';
        helper.searchHelper(component,event,getInputkeyWord);
       // var recId = event.currentTarget.dataset.id;
       // alert(recId)
       // console.log(recId);        
        component.set("v.Test",false);
    },
    onblur : function(component,event,helper){       
        //component.set("v.listOfSearchRecords", null );
        var forclose = component.find("searchRes");
        $A.util.addClass(forclose, 'slds-is-close');
        $A.util.removeClass(forclose, 'slds-is-open');
    },
    keyPressController : function(component, event, helper) {
        var getInputkeyWord = component.get("v.SearchKeyWord");
        if( getInputkeyWord.length > 0 ){
            var forOpen = component.find("searchRes");
            $A.util.addClass(forOpen, 'slds-is-open');
            $A.util.removeClass(forOpen, 'slds-is-close');
            helper.searchHelper(component,event,getInputkeyWord);
        }
        else{  
            component.set("v.listOfSearchRecords", null ); 
            var forclose = component.find("searchRes");
            $A.util.addClass(forclose, 'slds-is-close');
            $A.util.removeClass(forclose, 'slds-is-open');
        }
    },
    clear :function(component,event,heplper){
        //component.set("v.Test",true) 
        var pillTarget = component.find("lookup-pill");
        var lookUpTarget = component.find("lookupField"); 
        
        $A.util.addClass(pillTarget, 'slds-hide');
        $A.util.removeClass(pillTarget, 'slds-show');
        
        $A.util.addClass(lookUpTarget, 'slds-show');
        $A.util.removeClass(lookUpTarget, 'slds-hide');
        /*
        component.set("v.SearchKeyWord",null);
        component.set("v.listOfSearchRecords", null );
        component.set("v.selectedRecord", {} ); */  
    },
    handleComponentEvent : function(component, event, helper) {
        var selectedAccountGetFromEvent = event.getParam("recordByEvent");
        //alert("Parent cmp ::"+JSON.stringify(selectedAccountGetFromEvent.Name));
        // alert("Parent cmp ::"+JSON.stringify(selectedAccountGetFromEvent.Id));
        var id=selectedAccountGetFromEvent.Id;
        component.set("v.selectedRecord" , selectedAccountGetFromEvent);   
        var forclose = component.find("lookup-pill");
        $A.util.addClass(forclose, 'slds-show');
        $A.util.removeClass(forclose, 'slds-hide');
        var forclose = component.find("searchRes");
        $A.util.addClass(forclose, 'slds-is-close');
        $A.util.removeClass(forclose, 'slds-is-open');
        var lookUpTarget = component.find("lookupField");
        $A.util.addClass(lookUpTarget, 'slds-hide');
        $A.util.removeClass(lookUpTarget, 'slds-show');  
    },
})