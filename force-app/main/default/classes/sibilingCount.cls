public class sibilingCount {
    public static void getSibilingCount(){
		list<account> accounts = new list<account>();
		accounts = [SELECT Id,name,(SELECT Id FROM Contacts) FROM Account];
        system.debug(accounts);
        for(Account indAcc : accounts ){
            System.debug(indAcc.Name +(indAcc.contacts).size());
        }
    }
}