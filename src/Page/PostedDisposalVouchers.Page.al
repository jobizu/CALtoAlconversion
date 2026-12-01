page 59125 "Posted  Disposal Vouchers"
{
    Editable = false;
    SourceTable = "File Disposal Voucher";
    SourceTableView = where(Posted = const(true), "Document Status" = const(Posted));
    PageType = List;
    CardPageId = "File Disposal Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Disposal Type"; "Disposal Type")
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
            }
        }
    }
}
