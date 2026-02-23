trigger chnage on Pricebook2ChangeEvent (after insert) {
system.debug('hello'+trigger.new);
}