page 65023 "Research Collaboration List"
{
    Editable = false;
    SourceTable = "Research Output Affiliations";
    PageType = List;
    CardPageId = "Research Affiliation Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Research Output ID"; "Research Output ID")
                {
                }
                field("Contact ID"; "Contact ID")
                {
                }
                field("Affiliation Details"; "Affiliation Details")
                {
                }
            }
        }
    }
}
