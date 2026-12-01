page 56141 "Movement Voucher Lines"
{
    SourceTable = "ICT Issuance Voucher Lines";
    PageType = ListPart;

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
                field("Current Assigned Employee"; "Current Assigned Employee")
                {
                }
                field("Dpt Current Assigned"; "Dpt Current Assigned")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("FA No"; "FA No")
                {
                    Visible = false;
                }
                field("Reason For Movement"; "Reason For Movement")
                {
                }
            }
        }
    }
}
