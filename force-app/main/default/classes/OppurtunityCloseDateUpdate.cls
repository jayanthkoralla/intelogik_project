public class OppurtunityCloseDateUpdate {
    public Static void updateCloseDate(list<Opportunity> opps){
        for(Opportunity opp : opps){
            if(opp.StageName =='Prospecting'){
            	opp.CloseDate = Date.Today()+30;
            }
            if(opp.CloseDate < Date.Today()){
                
            		opp.addError('CloseDate Cannot be earlier date');                
            }
        }        
    }
    public static void preventDelete(list<Opportunity> opps){
        for(Opportunity opp : opps){
            if(opp.StageName == 'Closed Won'){
            	opp.addError('Can\'t delete the closed won opportunity');
            }
        }
    }
}