page 56119 "ICT Helpdesk Setups"
{
    SourceTable = "ICT Helpdesk Global Parameters";
    PageType = Card;
    CardPageId = "ICT Helpdesk Setup Card";

    layout
    {
        area(Content)
        {
            group("Group")
            {
                Caption = 'General Details';
                field("User Feedback Duration"; "User Feedback Duration")
                {
                }
                field("Assigned Issue Duration"; "Assigned Issue Duration")
                {
                }
                field("ICT Email"; "ICT Email")
                {
                }
            }
            group(Control6)
            {
                Caption = 'Number Series';
                field("ICT Issuance Voucher Nos."; "ICT Issuance Voucher Nos.")
                {
                }
                field("ICT Inventory Nos"; "ICT Inventory Nos")
                {
                }
            }
        }
    }
}
