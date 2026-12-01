page 75091 "Vendor Reinstatement list"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Vendor Debarment Voucher";
    SourceTableView = where("Document Type" = const(Reinstatement));
    PageType = List;
    CardPageId = "Vendor Reinstatement card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
            }
        }
    }
}
