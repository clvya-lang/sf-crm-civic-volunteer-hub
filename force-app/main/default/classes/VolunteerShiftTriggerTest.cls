@IsTest
private class VolunteerShiftTriggerTest {
    @IsTest
    static void testValidInsert() {
        Volunteer_Shift__c rec = new Volunteer_Shift__c(Name = 'Test VolunteerShift Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Volunteer_Shift__c inserted = [SELECT Id, Name FROM Volunteer_Shift__c WHERE Id = :rec.Id];
        System.assertEquals('Test VolunteerShift Record', inserted.Name, 'Record should insert cleanly.');
    }
}
