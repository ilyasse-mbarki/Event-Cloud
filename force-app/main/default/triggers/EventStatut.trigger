trigger EventStatut on CAMPX__Event__c (before insert) {
    for (CAMPX__Event__c c :trigger.new){
        c.CAMPX__Status__c='Planning'; 
       
    }
   
}