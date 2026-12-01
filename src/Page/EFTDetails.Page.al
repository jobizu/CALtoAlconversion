page 57082 "EFT Details"
{
    SourceTable = "EFT Details";
    SourceTableView = sorting("Header No", No);
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control1102760000)
            {
                field("Account No"; "Account No")
                {
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Staff No"; "Staff No")
                {
                    Editable = false;
                }
                field("Phone No."; "Phone No.")
                {
                    Visible = false;
                }
                field(Charges; Charges)
                {
                    Editable = false;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Destination Account Type"; "Destination Account Type")
                {
                    Caption = 'Type';
                }
                field(Amount; Amount)
                {
                }
                field("Not Available"; "Not Available")
                {
                    Caption = 'Not Avail.';
                    Editable = false;
                }
                field("Destination Account No"; "Destination Account No")
                {
                }
                field(DCHAR; DCHAR)
                {
                    Caption = 'CR';
                    Editable = false;
                }
                field("Destination Account Name"; "Destination Account Name")
                {
                }
                field("Bank No"; "Bank No")
                {
                }
                field("Payee Bank Name"; "Payee Bank Name")
                {
                    Editable = false;
                }
                field("Standing Order No"; "Standing Order No")
                {
                    Editable = false;
                }
                field(No; No)
                {
                    Editable = false;
                }
            }
        }
    }

    var
        DCHAR: Integer;
        NotAvailable: Boolean;
        AvailableBal: Decimal;
        Charges: Decimal;
        Accounts: Record Vendor;

    trigger OnAfterGetRecord()
    begin
        DCHAR:=0;
        DCHAR:=STRLEN("Destination Account No");

        NotAvailable:=TRUE;
        AvailableBal:=0;


        //Available Bal
        IF Accounts.GET("Account No") THEN BEGIN
        Accounts.CALCFIELDS(Accounts.Balance);
        //IF AccountTypes.GET(Accounts."Account Type") THEN BEGIN
        AvailableBal:=Accounts.Balance;

        IF Amount <= AvailableBal THEN
        NotAvailable:=FALSE;

        //END;
        END;

        //Available Bal
    end;
}
