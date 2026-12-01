table 59060 Themes
{
    LookupPageId = "Theme List";
    DrillDownPageId = "Theme List";

    fields
    {
        field(1; "Theme No"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Theme Name"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Theme No")
        {
            Clustered = true;
        }
    }
}
