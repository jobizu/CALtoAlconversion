page 57158 "Banked Staff Claims"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = Payments;
    DelayedInsert = false;
    SourceTableView = where("Payment Type" = const("Staff Claim"), Status = filter(Released), Posted = const(false), banked = const(true));
    PageType = List;
    CardPageId = "Aprroved Staff Claim";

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
                field("Account Name"; "Account Name")
                {
                    Caption = 'Payee';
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
                field("Total Amount"; "Total Amount")
                {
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
        }
    }
}
