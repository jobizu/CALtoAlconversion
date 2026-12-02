table 70004 "Votehead Types"
{
    // BC29: Page 'Missing Page 51511879' is missing
    // LookupPageId = "Missing Page 51511879";
    // BC29: Page 'Missing Page 51511879' is missing
    // DrillDownPageId = "Missing Page 51511879";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Votehead Type"; Text[250])
        {
        }
        field(3; "Votehead Category Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Votehead Category".Code;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, "Votehead Type")
        {
        }
    }
}
