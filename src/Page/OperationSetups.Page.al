page 59003 "Operation Setups"
{
    DeleteAllowed = false;
    SourceTable = "Fleet Management Setup";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Transport Req No"; "Transport Req No")
                {
                    LookupPageId = "No. Series";
                }
                field("Daily Work Ticket"; "Daily Work Ticket")
                {
                    LookupPageId = "No. Series";
                }
                field("Fuel Register"; "Fuel Register")
                {
                    LookupPageId = "No. Series";
                }
                field("Maintenance Request"; "Maintenance Request")
                {
                    LookupPageId = "No. Series";
                }
                field("Contract  No"; "Contract  No")
                {
                    LookupPageId = "No. Series";
                }
                field("Fuel Card No"; "Fuel Card No")
                {
                    LookupPageId = "No. Series";
                }
                field(No; No)
                {
                }
            }
        }
    }
}
