table 65006 "Research Project Area"
{
    LookupPageId = "Research Project Area List";
    DrillDownPageId = "Research Project Area List";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Research Program ID"; Code[50])
        {
            TableRelation = "Research Program";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF RProgram.GET("Research Program ID") THEN BEGIN
                  "Program Name":=RProgram.Name;
                  END;
            end;
        }
        field(3; "Program Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Project Area Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Research Program ID")
        {
            Clustered = true;
        }
    }

    var
        RProgram: Record "Research Program";
}
