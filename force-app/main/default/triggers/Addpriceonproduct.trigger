trigger Addpriceonproduct on Pricebook2 (after insert) {
system.debug(trigger.new);
}