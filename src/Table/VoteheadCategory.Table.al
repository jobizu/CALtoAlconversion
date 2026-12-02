table 70005 "Votehead Category"
{
    // BC29: Page 'Missing Page 51511880' is missing
    // LookupPageId = "Missing Page 51511880";
    // BC29: Page 'Missing Page 51511880' is missing
    // DrillDownPageId = "Missing Page 51511880";

    fields
    {
        field(1; "Votehead Type"; Code[20])
        {
            TableRelation = "Votehead Types";
        }
        field(2; Code; Code[20])
        {
            TableRelation = "G/L Account" where("Account Type" = const("Begin-Total"));

            trigger OnValidate()
            begin
                IF GLAccount.GET(Code) THEN
                 "Votehead Category":=GLAccount.Name;
            end;
        }
        field(3; "Votehead Category"; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Votehead Type", Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Votehead Type", Code, "Votehead Category")
        {
        }
    }

    var
        GLAccount: Record "G/L Account";
}
