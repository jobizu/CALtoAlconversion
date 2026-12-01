table 70213 "Purchase Contract Template"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Type"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Procurement Doc Template ID"; Code[30])
        {
            TableRelation = "Procurement Document Template"."Template ID";
            DataClassification = ToBeClassified;
            Description = 'Procurement Document Template ID';
        }
        field(5; "Default Language Code"; Code[30])
        {
            TableRelation = Language.Code;
            DataClassification = ToBeClassified;
        }
        field(6; "Governing Laws"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Max Contract Variation %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(8; "Defects Liability Period"; DateFormula)
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Defects Liability Period';
        }
        field(9; "Daily Liquidated Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Daily Liquidated Damages Unit Cost (LCY)';
            Description = 'Daily Liquidated Damages Unit Cost (LCY)';
        }
        field(10; "Liquidated Damages Limit %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Liquidated Damages Limit % (Contract Value)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Liquidated Damages Limit % (Contract Value)';
        }
        field(11; "Payment Retention %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(12; "Retention Amount Limit %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Retention Amount Limit % (Contract Value)';
            Description = 'Retention Amount Limit % (Contract Value)';
        }
        field(13; "Minimum Interim Certificate"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Interim Certificate Amount (LCY)';
            Description = 'Minimum Interim Certificate Amount (LCY)';
        }
        field(14; "Written Consent for 3rd Party"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Written Consent for 3rd Party Assignment';
            Description = 'Written Consent for 3rd Party Assignment';
        }
        field(15; "Limitation of Liability Clause"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Idemnification Clause"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Full Transfer of Ownership"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Full Transfer of Ownership  on Completion';
            Description = 'Full Transfer of Ownership  on Completion';
        }
        field(18; "Written Consent for Subcontr"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Written Consent for Subcontracting';
            Description = 'Written Consent for Subcontracting';
        }
        field(19; "Max Subcontractor Value %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(20; "Amicable Dispute Settlement"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Amicable Dispute Settlement Allowed';
            Description = 'Amicable Dispute Settlement Allowed';
        }
        field(21; "Appointer of Arbitrator"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Min Termination Notice Period"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Minimum Termination Notice Period';
        }
        field(23; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}
