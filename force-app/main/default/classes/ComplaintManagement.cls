global class ComplaintManagement implements Messaging.InboundEmailHandler {
	  global Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email, Messaging.InboundEnvelope envelope) {
		  Messaging.InboundEmailResult result = new Messaging.InboundEmailresult();
          System.debug('This Apex class got called!!!!!!!!');
          
          Company_Management__c cmpMan = new Company_Management__c();
          cmpMan.Complaint_Title__c = email.subject;
          cmpMan.Complaint_Message__c = email.plainTextBody;
          cmpMan.Complainer_Email__c = email.fromAddress;
          insert cmpMan;
          
          return result;
      }
  }