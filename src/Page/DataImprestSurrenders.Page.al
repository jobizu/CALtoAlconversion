page 57127 "Data Imprest Surrenders"
{
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Surrender), Status = filter(Open | "Pending Approval"));
    PageType = List;
    CardPageId = "Data Imprest Surrender";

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
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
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

    actions
    {
        area(Processing)
        {
            action(Print)
            {
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("No.","No.");
                    REPORT.RUN(57002,TRUE,TRUE);
                    RESET;
                end;
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."post surrender" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."post surrender" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Imprest Type":="Imprest Type"::"Project Imprest";
        "Payment Type":="Payment Type"::Surrender;
        "Document Type":="Document Type"::Surrender;
    end;
}
