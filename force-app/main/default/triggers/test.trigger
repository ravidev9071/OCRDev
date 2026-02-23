trigger test on Account (before insert,after insert,before update) {
    system.debug('before'+trigger.old);
    system.debug('after'+trigger.old);
}