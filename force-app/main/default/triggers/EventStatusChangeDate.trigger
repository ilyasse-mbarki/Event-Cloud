trigger EventStatusChangeDate on CAMPX__Event__c (before insert, before update) {
    if (Trigger.isInsert) {
        for (CAMPX__Event__c evt : Trigger.new) {
            evt.CAMPX__StatusChangeDate__c = System.now();
        }
    }
    if (Trigger.isUpdate) {
        for (CAMPX__Event__c evt : Trigger.new) {
            CAMPX__Event__c oldEvt = Trigger.oldMap.get(evt.Id);
            if (evt.CAMPX__Status__c != oldEvt.CAMPX__Status__c) {
                evt.CAMPX__StatusChangeDate__c = System.now();
            }
        }
    }
}