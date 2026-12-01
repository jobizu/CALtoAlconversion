page 56153 "Submitted Issuance  Lines"
{
    Editable = true;
    SourceTable = "ICT Issuance Voucher Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Select; Select)
                {
                }
                field(Code; Code)
                {
                    Editable = true;
                }
                field(Description; Description)
                {
                    Editable = true;
                }
                field("Serial No."; "Serial No.")
                {
                    Editable = true;
                }
                field("Duration of Use start date"; "Duration of Use start date")
                {
                    Editable = true;
                }
                field("Duration of Use end date"; "Duration of Use end date")
                {
                    Editable = true;
                }
                field("Duration of Use"; "Duration of Use")
                {
                    Editable = true;
                }
                field(Comment; Comment)
                {
                    Editable = true;
                }
            }
        }
    }
}
