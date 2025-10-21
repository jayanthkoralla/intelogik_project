public without sharing class PortfolioFileController {
    @AuraEnabled(cacheable=true)
    public static String getFileUrl(String fileId) {
        try {
            ContentVersion cv = [
                SELECT Id, IsDeleted 
                FROM ContentVersion 
                WHERE ContentDocumentId = :fileId 
                ORDER BY CreatedDate DESC 
                LIMIT 1
            ];
		System.debug(cv);
            if (cv != null && !cv.IsDeleted) {
				System.debug('Above Return');
                return '/sfc/servlet.shepherd/version/download/' + cv.Id;				
            }
        } catch (Exception e) {
			System.debug('Getting Error');
            System.debug('Error retrieving file: ' + e.getMessage());
        }
        return null;
    }
}