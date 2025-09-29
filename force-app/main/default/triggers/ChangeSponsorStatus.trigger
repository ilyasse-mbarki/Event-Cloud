trigger ChangeSponsorStatus on CAMPX__Sponsor__c (before insert) {
    for(CAMPX__Sponsor__c spr :Trigger.new){
        if (String.isBlank(spr.CAMPX__Status__c))	{
                spr.CAMPX__Status__c='Pending';  
            
        }
  
    }
}