/**
* @File Name : PracticeFetchingRecordsClass.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : December 25, 2024
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | December 25, 2024 |   | Initial Version
**/

public class PracticeFetchingRecordsClass {
	@AuraEnabled(cacheable=true)
	public static list<Account> getRecords(){
		List<Account> accounts = new List<Account>();
		accounts = [select id,name,phone from Account];
		return accounts;
	}
}