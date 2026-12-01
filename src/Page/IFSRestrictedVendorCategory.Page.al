page 75128 "IFS Restricted Vendor Category"
{
    SourceTable = "IFS Restricted Vendor Category";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Restricted Vendor Category ID"; "Restricted Vendor Category ID")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
