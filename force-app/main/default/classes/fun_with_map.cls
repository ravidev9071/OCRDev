public class fun_with_map {
    public static void map1()
    {
        Map<Id, List<Id>> userRoleToUsers = new Map<Id, List<Id>>();
        
        for(User newUser : [SELECT UserRoleId FROM User LIMIT 50000]) {
            if(userRoleToUsers.containsKey(newUser.UserRoleId)) {
                List<Id> usersId = userRoleToUsers.get(newUser.UserRoleId);
                usersId.add(newUser.Id);
                userRoleToUsers.put(newUser.UserRoleId, usersId);
            } else {
                userRoleToUsers.put(newUser.UserRoleId, new List<Id> { newUser.Id });
            }
        }
        system.debug('result:::'+userRoleToUsers);
    }
}