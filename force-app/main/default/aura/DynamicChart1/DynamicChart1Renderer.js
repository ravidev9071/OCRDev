({
    afterRender: function(cmp) {
        if (cmp.moveComplete) return;

        var holdingPen = cmp.getElement(),
            target = cmp.get("v.targetElement");

        if (target && target.appendChild){
            target.appendChild(holdingPen);
            cmp.moveComplete = true;
        }
    }
})