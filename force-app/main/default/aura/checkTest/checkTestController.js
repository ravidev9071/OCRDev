({
	singleSelect : function(component,event,helper){
        var currentSelectedValue = event.getSource().get("v.value"); //Returns true or false
        var currentSelectedText = event.getSource().get("v.text"); // Returns Id of the record
        console.log('==========currentSelectedValue========'+currentSelectedValue);
        console.log('==========currentSelectedText======='+currentSelectedText);
        if(currentSelectedValue){
            //var currentCount = component.get("v.selectedCount");
            component.set("v.selectedCount", component.get("v.selectedCount") + 1)
            
        }
        
    },


//Lighting JS Method for selecting all checkboxes when one checkbox(in th) is selected

selectAll: function(component, event, helper) {
        var selectedHeaderCheck = event.getSource().get("v.value");//Main Check box
        console.log('=========selectedHeaderCheck========='+selectedHeaderCheck);
        var getAllId = component.find("boxPack"); //All checkboxes repeating in aura:iteration
        console.log('=========getAllId========='+getAllId);
        if (selectedHeaderCheck == true) {
            for (var i = 0; i < getAllId.length; i++) {
                component.find("boxPack")[i].set("v.value", true);
                component.set("v.selectedCount", getAllId.length);
               } 
        }else{
            for(var i=0;i<getAllId.length;i++){
                component.find("boxPack")[i].set("v.value",false);
                component.set("v.selectedCount", 0);
            }
        }
    },
   
})