page 70086 "Bid Winner"
{
    SourceTable = Bidders;
    SourceTableView = where("Failed Mandatory" = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Ref No."; "Ref No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Recommended Winner"; "Recommended Winner")
                {
                }
            }
        }
    }
}
