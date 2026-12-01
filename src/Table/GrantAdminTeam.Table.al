table 65028 "Grant Admin Team"
{
    LookupPageId = "Grant Admin Teams List";
    DrillDownPageId = "Grant Admin Teams List";

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Next Task"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No", Code)
        {
            Clustered = true;
        }
    }

    var
        Res: Record Resource;
}
