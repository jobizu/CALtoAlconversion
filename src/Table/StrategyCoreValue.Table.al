table 80011 "Strategy Core Value"
{
    LookupPageId = "Strategy Core Value";
    DrillDownPageId = "Strategy Core Value";

    fields
    {
        field(1; "Strategic Plan ID"; Code[30])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Core Value"; Code[255])
        {
            TableRelation = "Core Values".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Corevalue.RESET;
                Corevalue.SETRANGE(Description,"Core Value");
                IF Corevalue.FIND('-') THEN BEGIN
                  Description:=Corevalue.Description;
                END;
            end;
        }
        field(3; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Core Value")
        {
            Clustered = true;
        }
    }

    var
        Corevalue: Record "Core Values";
}
