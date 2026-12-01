page 56088 "Lodging Mode"
{
    SourceTable = "Customer Group &  Mode";
    SourceTableView = where("Customer Group" = filter(false));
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
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
