page 75261 "Purchase Contract Documents"
{
    SourceTable = "Purchase Contract Documents";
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
                field("No."; "No.")
                {
                }
                field("Document Type ID"; "Document Type ID")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
