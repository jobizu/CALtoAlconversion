table 70125 "Project Role Code"
{
    LookupPageId = "Project Role Code";
    DrillDownPageId = "Project Role Code";

    fields
    {
        field(1; "Project Role Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Title/Designation Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Project Role Code")
        {
            Clustered = true;
        }
    }
}
