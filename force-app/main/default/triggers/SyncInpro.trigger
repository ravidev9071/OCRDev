trigger SyncInpro on Attachment (after insert) {

    system.debug(trigger.new);
}