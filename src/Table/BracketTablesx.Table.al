table 69008 "Bracket Tablesx"
{
    LookupPageId = "Brackets Table";
    DrillDownPageId = "Brackets Table";

    fields
    {
        field(1; "Bracket Code"; Code[10])
        {
            NotBlank = true;
        }
        field(2; "Bracket Description"; Text[80])
        {
        }
        field(3; "Effective Starting Date"; Date)
        {
        }
        field(4; "Effective End Date"; Date)
        {
        }
        field(5; Annual; Boolean)
        {
        }
        field(6; Gratuity; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Bracket Code")
        {
            Clustered = true;
        }
    }
}
