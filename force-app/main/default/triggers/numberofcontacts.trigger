trigger numberofcontacts on Account(before insert,before update){
    ContactCount.getNumberOfContacts(Trigger.new);  
}