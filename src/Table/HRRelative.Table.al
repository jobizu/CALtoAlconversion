table 69113 "HR Relative"
{
    LookupPageId = "HR Relative";

    fields
    {
        field(1; Code; Code[10])
        {
            NotBlank = true;
        }
        field(2; Relationship; Text[30])
        {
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
