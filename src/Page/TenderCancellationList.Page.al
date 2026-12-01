page 75258 "Tender Cancellation List"
{
    SourceTable = "Tender Cancellation Voucher";
    PageType = List;
    CardPageId = "Tender Cancellation Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Invitation Notice No"; "Invitation Notice No")
                {
                }
                field("Tender No."; "Tender No.")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field(Posted; Posted)
                {
                }
            }
        }
    }
}
