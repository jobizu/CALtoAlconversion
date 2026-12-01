page 75110 "Tender Cancel Reason Code"
{
    SourceTable = "Tender Cancel Reason Code";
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
                field(Description; Description)
                {
                }
                field("No. of Cancelled IFSs"; "No. of Cancelled IFSs")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
