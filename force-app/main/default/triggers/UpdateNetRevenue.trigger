trigger UpdateNetRevenue on CAMPX__Event__c (before insert, before update) {
    
    for (CAMPX__Event__c spr : Trigger.new){
        if(!(spr.CAMPX__TotalExpenses__c== Null || spr.CAMPX__GrossRevenue__c==Null  )){
           
           spr.CAMPX__NetRevenue__c = spr.CAMPX__GrossRevenue__c - spr.CAMPX__TotalExpenses__c;
        }
        else { spr.CAMPX__NetRevenue__c=Null;
               
      }
        
       
    }

}