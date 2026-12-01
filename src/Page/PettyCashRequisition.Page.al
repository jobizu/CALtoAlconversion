page 57145 "Petty Cash Requisition"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Petty Cash"), Status = filter(Open | "Pending Approval"), Posted = const(false), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Petty Cash Voucher";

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
                    Visible = false;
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
                    Visible = false;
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
                    Editable = false;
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
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        SETRANGE("Created By",USERID);
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //Live := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //Live := TRUE;
    end;
}
