table 70006 Voteheads
{
    // BC29: Page 'Missing Page 51511881' is missing
    // LookupPageId = "Missing Page 51511881";
    // BC29: Page 'Missing Page 51511881' is missing
    // DrillDownPageId = "Missing Page 51511881";

    fields
    {
        field(1; "Votehead Type"; Code[20])
        {
            TableRelation = "Votehead Types";
        }
        field(2; "Votehead Category"; Code[20])
        {
            TableRelation = "Votehead Category".Code;
        }
        field(3; Code; Code[20])
        {
        }
        field(4; "Votehead Description"; Text[250])
        {
        }
        field(5; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account" where("Account Type" = const(Posting));
        }
    }
    keys
    {
        key(Key1; "Votehead Type", "Votehead Category", Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Votehead Type", "Votehead Category", Code, "Votehead Description")
        {
        }
    }
}
