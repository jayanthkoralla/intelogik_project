trigger DeleteRespAccount on Account (before delete) {

    DeleteRespectiveUserAccount.DeleteAccount(Trigger.old);

}