page 75088 "Debarment Reason Code"
{
    SourceTable = "Debarment Reason Code";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Reason Category"; "Reason Category")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Vendors"; "No. of Vendors")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
