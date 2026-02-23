trigger Contact_role on Opportunity (after insert) {

    system.debug('trigger.new'+trigger.new);
}