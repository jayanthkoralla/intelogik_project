global with sharing class apexToLwcEx1 {
    webservice static list<account> apexToLwcEx1() {
        list<account> accounts = new list<account>();
        accounts = [SELECT Id,Name,BillingAddress,Phone,Website FROM Account];
        return accounts;
    }
}