page 56151 "Leasing Voucher Lines"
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
                field("Serial No."; "Serial No.")
                {
                }
                field("Duration of Use start date"; "Duration of Use start date")
                {
                }
                field("Duration of Use end date"; "Duration of Use end date")
                {
                }
                field("Duration of Use"; "Duration of Use")
                {
                }
                field("FA No"; "FA No")
                {
                    Visible = false;
                }
                field(Comment; Comment)
                {
                }
            }
        }
    }
}
