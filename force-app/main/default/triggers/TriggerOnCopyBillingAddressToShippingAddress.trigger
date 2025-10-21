trigger TriggerOnCopyBillingAddressToShippingAddress on Account (before insert,before update) {
    if(Trigger.isInsert && Trigger.isbefore){
        CopyBillingAddressToShippingAddress.CopyBillingAddress(Trigger.new);
    }
}