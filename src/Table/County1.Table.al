table 72010 County1
{
    // BC29: Page 'Missing Page 72008' is missing
    // LookupPageId = "Missing Page 72008";
    // BC29: Page 'Missing Page 72008' is missing
    // DrillDownPageId = "Missing Page 72008";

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
