({
	helperMethod : function(component, event, helper) {
		component.set('v.columns', [
            {label: 'Master', fieldName: '', type: ''},
            {label: 'First Name', fieldName: 'FirstName', type: 'text'},
            {label: 'Last Name', fieldName: 'LastName', type: 'text'},
            {label: 'Company', fieldName: 'Company', type: 'text'},
            {label: 'Email', fieldName: 'Email', type: 'email'},
            {label: 'Phone', fieldName: 'Phone', type: 'phone'},
            {label: 'Street', fieldName: 'Street', type: 'textarea'},
            {label: 'City', fieldName: 'City', type: 'string'}
        ]);
         var action=component.get("c.getLead");
        action.setCallback(this,function(res) {
            var test=res.getState();
            var data=res.getReturnValue();
            if(data!=""){
                if(test=="SUCCESS"){
                    component.set("v.data",data);
                }
            }
            else{alert("Record Not Available");}
        } );
        $A.enqueueAction(action);
	}
})