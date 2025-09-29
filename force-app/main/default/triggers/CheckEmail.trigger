trigger CheckEmail on CAMPX__Sponsor__c (after insert) {
    for (CAMPX__Sponsor__c spr : Trigger.new){
        
        if (String.isBlank(spr.CAMPX__Email__c)){
            spr.addError('A sponsor can not be created without an email address');
        }
    }
}