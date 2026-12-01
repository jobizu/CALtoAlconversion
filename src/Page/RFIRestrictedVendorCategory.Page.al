page 75047 "RFI Restricted Vendor Category"
{
    SourceTable = "RFI Restricted Vendor Category";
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
                field("Prequalification Category ID"; "Prequalification Category ID")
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
