page 75097 "Tender Document Source"
{
    SourceTable = "Tender Document Source";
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
                field("Url Link"; "Url Link")
                {
                }
                field("Default IFS Bid Charge Code"; "Default IFS Bid Charge Code")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
