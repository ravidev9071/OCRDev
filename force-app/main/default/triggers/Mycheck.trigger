trigger Mycheck on Account (before update) {
    system.debug('Tested as:::---'+trigger.oldMap);
    
    
}