page 56137 "Issuance Voucher Lines"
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

    trigger OnInit()
    begin
        "Leasing/Issuing":="Leasing/Issuing"::Issuing;
    end;

    trigger OnOpenPage()
    begin
        "Leasing/Issuing":="Leasing/Issuing"::Issuing;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Leasing/Issuing":="Leasing/Issuing"::Issuing;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Leasing/Issuing":="Leasing/Issuing"::Issuing;
    end;
}
