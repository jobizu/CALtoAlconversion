page 57055 "Posted Imprest Requisitions"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Imprest), Status = filter(Released), Posted = const(true));
    PageType = List;
    CardPageId = "Posted Imprest Requisition";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                    Caption = 'Paying Bank';
                }
                field(Date; Date)
                {
                }
                field(Surrendered; Surrendered)
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
                field(Selected; Selected)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field(Payee; Payee)
                {
                }
                field(Status; Status)
                {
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
            systempart(Control1000000015; Notes)
            {
            }
            systempart(Control1000000016; Links)
            {
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        /*
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Post Requisition" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;

        */

    end;

    trigger OnAfterGetRecord()
    begin
        /*

        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Post Requisition" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;

        */
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Imprest Type":="Imprest Type"::"Project Imprest";
    end;
}
