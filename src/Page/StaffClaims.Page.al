page 57107 "Staff Claims"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Staff Claim"), Status = filter(Open | "Pending Approval"), Posted = const(false), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Staff Claim";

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
                field(Payee; Payee)
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field(Status; Status)
                {
                }
                field(Posted; Posted)
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Total Amount"; "Total Amount")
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
        UserSetup1: Record "User Setup";

    trigger OnOpenPage()
    begin
        UserSetup1.GET(USERID);
        IF UserSetup1."Accounts User"=FALSE THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Created By",USERID);
          FILTERGROUP(0);
          END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::"Staff Claims";
    end;
}
