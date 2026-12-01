page 65019 "Grants Setup List"
{
    Editable = false;
    SourceTable = "Grants Setup";
    PageType = List;
    CardPageId = "Grants Setup Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Research Iinfrastructure Nos"; "Research Iinfrastructure Nos")
                {
                }
                field("Research Output Nos"; "Research Output Nos")
                {
                }
                field("Researcher Nos"; "Researcher Nos")
                {
                }
            }
        }
    }
}
