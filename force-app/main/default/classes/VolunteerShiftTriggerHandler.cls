/**
 * @description Handler class for VolunteerShiftTrigger
 * Enforces data quality and business rules for Hands On Atlanta Volunteer & Partner CRM.
 */
public with sharing class VolunteerShiftTriggerHandler {
    public static void validateRecords(List<Volunteer_Shift__c> records) {
        for (Volunteer_Shift__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Volunteer_Shift__c.');
            }
        }
    }
}
