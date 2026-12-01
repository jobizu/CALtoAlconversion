table 80018 "Strategy Sub_Activity Entry"
{
    LookupPageId = "Strategy Activities Entries";
    DrillDownPageId = "Strategy Activities Entries";

    fields
    {
        field(1; "Strategic Plan ID"; Code[50])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Theme ID"; Code[50])
        {
            TableRelation = "Strategic Theme"."Theme ID";
            DataClassification = ToBeClassified;
        }
        field(3; "Objective ID"; Code[50])
        {
            TableRelation = "Strategic Objective".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Strategy ID"; Code[50])
        {
            TableRelation = Strategy.Code;
            DataClassification = ToBeClassified;
        }
        field(5; "Activity ID"; Code[50])
        {
            TableRelation = "Strategic Initiative".Code;
            DataClassification = ToBeClassified;
        }
        field(6; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(7; "Entry Description"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Entry Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Planned,Actual';
            OptionMembers = Planned,Actual;
        }
        field(9; "Year Reporting Code"; Code[50])
        {
            TableRelation = "Annual Reporting Codes".Code;
            DataClassification = ToBeClassified;
        }
        field(10; "Quarter Reporting Code"; Code[50])
        {
            TableRelation = "Quarterly Reporting Periods" where("Year Code" = field("Year Reporting Code"));
            DataClassification = ToBeClassified;
        }
        field(11; "Planning Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Primary Directorate"; Code[100])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(" "));
            DataClassification = ToBeClassified;
        }
        field(13; "Primary Department"; Code[100])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(14; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Cost Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "External Document No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Source Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Strategic Plan,Perfomance Contract';
            OptionMembers = "Strategic Plan","Perfomance Contract";
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Entry No")
        {
            Clustered = true;
        }
    }
}
