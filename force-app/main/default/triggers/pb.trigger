trigger pb on Pricebook2 (before insert,before update) {
system.debug(trigger.new);
}