global class GridController {
String accName='test14';
public GridController() {

}

@RemoteAction
global static List<Contact> showContacts(){
   
    List<Contact> lst_contacts = new List<Contact>([select id, name from contact where Account.Name LIKE : 'test14']);
    system.debug('test::'+lst_contacts);
    return lst_contacts;
}
}