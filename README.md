# Civic Volunteer & Community Partner CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-civic-volunteer-hub)

**Category:** Industry Vertical (High-Volume Civic Volunteer Management)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
High-volume civic volunteerism CRM modeled to support 20,000+ volunteers and 150+ community partner organizations, shift scheduling, and civic impact hours.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Partner_Organization__c`** (Partner Organization): 3 custom fields
- **`Volunteer_Shift__c`** (Volunteer Shift): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Civic Volunteer & Community Partner CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `VolunteerShiftTrigger`, `VolunteerShiftTriggerHandler`, and `VolunteerShiftTriggerTest` (Ensures Hours Logged is non-negative and prevents negative shift durations.)
- **Record-Triggered Flow:** Automated after-save Flow on `Volunteer_Shift__c` (Tracks completed civic volunteer shifts for partner impact dashboards.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Partner_Organization {
        string Name
        picklist Focus_Area
        checkbox Active_Partner
        number Total_Volunteer_Slots
    }
    Volunteer_Shift {
        string Name
        lookup Partner_Organization
        date Shift_Date
        number Hours_Logged
        picklist Shift_Status
    }
    Partner_Organization ||--o{ Volunteer_Shift : "Partner Organization"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-civic-volunteer-hub.git
cd sf-crm-civic-volunteer-hub
sf org create scratch -f config/project-scratch-def.json -a sf-crm-civic-volunteer-hub -d 14
sf project deploy start -o sf-crm-civic-volunteer-hub
sf org assign permset -n sf_crm_civic_volunteer_hub_Admin -o sf-crm-civic-volunteer-hub
sf data import tree -p data/sample-data-plan.json -o sf-crm-civic-volunteer-hub
sf apex run test -n VolunteerShiftTriggerTest -r human -o sf-crm-civic-volunteer-hub
sf org open -o sf-crm-civic-volunteer-hub
```
