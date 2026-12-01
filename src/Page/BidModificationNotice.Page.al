page 75154 "Bid Modification Notice"
{
    SourceTable = "Bid Modification Notice";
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
                field("Bid Action Type"; "Bid Action Type")
                {
                }
                field("Notice Date"; "Notice Date")
                {
                }
                field("Bid No."; "Bid No.")
                {
                }
                field("IFS No."; "IFS No.")
                {
                }
                field("Reason for Action"; "Reason for Action")
                {
                }
                field("External Reference No"; "External Reference No")
                {
                }
            }
        }
    }
}
