table 80002 "Annual Reporting Codes"
{
    LookupPageId = "Annual Reporting Codes";
    DrillDownPageId = "Annual Reporting Codes";

    fields
    {
        field(1; Code; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Reporting Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Reporting End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Current Year"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Annual Procurement Plan"; Code[20])
        {
            TableRelation = "Procurement Header".No where(Status = const(Approved));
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
