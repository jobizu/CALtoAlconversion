page 57014 "Approved Imprest Requisitions"
{
    Editable = true;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Imprest), Status = filter(Released), Posted = const(false), "Send for Posting" = const(false), banked = const(false));
    PageType = List;
    CardPageId = "Approved Imprest Requisition";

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
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Editable = false;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                    Editable = false;
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                    Editable = false;
                }
                field(Payee; Payee)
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
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                    Editable = false;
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
        area(Reporting)
        {
        }
        area(Navigation)
        {
            group(Action4)
            {
                Caption = 'P&osting';
                Image = Post;
                action("Banked Imprest Requisition")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendTo;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Payments.RESET;
                        Payments.SETRANGE(Select,TRUE);
                        Payments.SETRANGE("Payment Type",Payments."Payment Type"::Imprest);
                        IF Payments.FIND('-') THEN BEGIN
                          REPEAT
                             Payments.banked:=TRUE;
                             Payments.MODIFY;
                            UNTIL Payments.NEXT=0;
                        END;
                        MESSAGE('Banked Successfully');
                    end;
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";
        Payments: Record Payments;

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Post Requisition" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Post Requisition" =FALSE THEN
        SETRANGE("Created By",USERID);
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Imprest Type":="Imprest Type"::"Project Imprest";
    end;
}
