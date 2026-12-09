/**
 * @description Domain trigger for Volunteer_Shift__c (Hands On Atlanta Volunteer & Partner CRM)
 * Rule: Ensures Hours Logged is non-negative and prevents negative shift durations.
 */
trigger VolunteerShiftTrigger on Volunteer_Shift__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        VolunteerShiftTriggerHandler.validateRecords(Trigger.new);
    }
}
