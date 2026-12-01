table 69125 "Training Source"
{
    LookupPageId = "Training Needs Card";

    fields
    {
        field(1; Source; Code[50])
        {
            NotBlank = true;
        }
        field(2; Remarks; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; Source)
        {
            Clustered = true;
        }
    }
}
