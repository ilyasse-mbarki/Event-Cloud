trigger SetCamptier on CAMPX__Sponsor__c (before insert, before update) {
    for (CAMPX__Sponsor__c sponsor : Trigger.new){
        
        Decimal amount=sponsor.CAMPX__ContributionAmount__c;
      if (amount != null && amount > 0 && amount < 1000) {
            sponsor.CAMPX__Tier__c = 'Bronze';
        } else if (amount >= 1000 && amount < 5000) {
            sponsor.CAMPX__Tier__c = 'Silver';
        } else if (amount >= 5000) {
            sponsor.CAMPX__Tier__c = 'Gold';
        }

}
}