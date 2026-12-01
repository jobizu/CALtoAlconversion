page 57110 "Approved Staff Claims"
{
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Staff Claim"), Status = filter(Released), Posted = const(false), banked = const(false), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Aprroved Staff Claim";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Select; Select)
                {
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field("Account Name"; "Account Name")
                {
                    Caption = 'Payee';
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Posted; Posted)
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Editable = false;
                }
                field("Posted Date"; "Posted Date")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Total Amount"; "Total Amount")
                {
                    Editable = false;
                }
            }
            systempart(Control1000000020; Links)
            {
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000019; Notes)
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
            action("Banked Staff Claim")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Payments.RESET;
                    Payments.SETRANGE(Select,TRUE);
                    Payments.SETRANGE("Payment Type",Payments."Payment Type"::"Staff Claim");
                    Payments.SETRANGE(banked,FALSE);
                    IF Payments.FIND('-') THEN BEGIN
                      REPEAT
                         Payments.banked:=TRUE;
                         Payments.MODIFY(TRUE);
                        UNTIL Payments.NEXT=0;
                    END;
                    MESSAGE('Banked Successfully');
                end;
            }
        }
    }

    var
        Payments: Record Payments;
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        /*IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        SETRANGE("Created By",USERID);
        END*/
    end;
}
