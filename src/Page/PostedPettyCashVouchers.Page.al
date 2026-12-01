page 57163 "Posted  Petty Cash Vouchers"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = Payments;
    SourceTableView = where(Posted = const(true), Status = const(Released), "Payment Type" = const("Petty Cash"));
    PageType = List;
    CardPageId = "Posted  Petty Cash Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Visible = false;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field("Created By"; "Created By")
                {
                }
                field(Status; Status)
                {
                }
                field(Posted; Posted)
                {
                    Visible = false;
                }
                field("Posted By"; "Posted By")
                {
                    Visible = false;
                }
                field("Posted Date"; "Posted Date")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000019; Notes)
            {
            }
            systempart(Control1000000020; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Petty Cash Voucher")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Print;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(57003,TRUE,TRUE,Rec);
                    SETRANGE("No.");
                end;
            }
        }
    }

    var
        Usersetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF Usersetup.GET(USERID) THEN BEGIN
        IF Usersetup."Accounts User"=FALSE THEN
        SETRANGE("Created By",USERID);
        END
    end;
}
