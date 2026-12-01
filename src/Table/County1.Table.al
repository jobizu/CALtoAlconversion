table 72010 County1
{
    LookupPageId = "Missing Page 72008";
    DrillDownPageId = "Missing Page 72008";

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Description:=UPPERCASE(Description);
            end;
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
