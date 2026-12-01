page 57021 "Petty Cash Surrenders"
{
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Petty Cash Surrender"), Status = const(Released), Posted = const(true), Surrendered = const(false), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Petty Cash Surrender";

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
                }
                field("Petty Cash No."; "Reference No.")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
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
                field("Posted By"; "Posted By")
                {
                }
                field("Posted Date"; "Posted Date")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Petty Cash Amount"; "Petty Cash Amount")
                {
                }
                field("Actual Petty Cash Amount Spent"; "Actual Petty Cash Amount Spent")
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
            action("Archieve Document")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = AddAction;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to Archieve this Document??',FALSE) =TRUE THEN BEGIN
                      "Archive Document":=TRUE;
                      MESSAGE('Action Complete!');
                      END;
                end;
            }
        }
    }
}
