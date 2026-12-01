page 57025 "Imprest Surrenders"
{
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Surrender), Status = filter(Open | "Pending Approval"), "Document Type" = const(Surrender), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Imprest Surrender";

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
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Reference No."; "Reference No.")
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
                      MODIFY;
                      MESSAGE('Action Complete!');
                      END;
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
