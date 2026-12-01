page 75247 "Tender Addendum Type"
{
    SourceTable = "Tender Addendum Type";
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
                field("No. of Addendum Notices"; "No. of Addendum Notices")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
