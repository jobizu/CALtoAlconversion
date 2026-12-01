page 75170 "RFI Responsibility Center"
{
    SourceTable = "RFI Responsibility Center";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Type"; "Document Type")
                {
                }
                field("Document No"; "Document No")
                {
                }
                field("Responsibility Center ID"; "Responsibility Center ID")
                {
                }
                field("Operating Unit Type"; "Operating Unit Type")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
