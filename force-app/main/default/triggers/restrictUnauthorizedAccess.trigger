trigger restrictUnauthorizedAccess on Account (before insert,before update) {
    restrictDataEditingForUsers.restrictEdit(Trigger.new);
}