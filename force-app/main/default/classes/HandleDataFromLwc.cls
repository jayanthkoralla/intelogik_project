public with sharing class HandleDataFromLwc {
    @AuraEnabled
    public static String receiveData(Account acc) {

        System.debug(acc);
        return 'Data Sent';

    }
}