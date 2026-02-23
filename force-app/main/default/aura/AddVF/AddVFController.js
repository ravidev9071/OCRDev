({
    addtocard : function(component, event, helper) {
        var tst= event.getSource().get('v.name');
        console.log(tst);
        // alert("Added to Card  "+tst);
        component.set('v.Num',component.get('v.Num')+1);
    }    
})