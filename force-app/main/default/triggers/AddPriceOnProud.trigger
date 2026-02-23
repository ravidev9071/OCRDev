trigger AddPriceOnProud on Pricebook2ChangeEvent (after insert) {

    system.debug(trigger.new);
}