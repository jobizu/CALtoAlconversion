page 57070 "Posted Warrant Voucher"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = Payments;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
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
                    Caption = 'Transaction No.';
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Source of Funds';
                }
                field("Imprest Voucher Amount"; "Imprest Voucher Amount")
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                    Editable = false;
                }
                field("Job Task No"; "Job Task No")
                {
                    Editable = false;
                }
                field("Job Name"; "Job Name")
                {
                    Editable = false;
                }
                field("Job Task Name"; "Job Task Name")
                {
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                    Editable = false;
                }
                field("Job Task Remaining Amount"; "Job Task Remaining Amount")
                {
                    Editable = false;
                }
            }
            part(Control17; "Posted Imprest Voucher Lines")
            {
                SubPageLink = No = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control19; Notes)
            {
            }
            systempart(Control18; Links)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            group(Action29)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action28)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(56000), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
            }
            group(Action26)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Action25)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Visible = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);

                        // IF Status<>Status::Released THEN
                        // ERROR(Txt0001);
                        // IF Status=Status::Released THEN BEGIN
                        SETRANGE("No.","No.");
                        REPORT.RUN(57012,TRUE,TRUE,Rec)
                    end;
                }
                action(Action24)
                {
                    Ellipsis = true;
                    Caption = 'Print Bank Schedule';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);

                        RESET;
                        SETRANGE("No.","No.");
                        REPORT.RUN(57013,TRUE,FALSE,Rec)
                    end;
                }
                action("Recreate Surrender Lines")
                {

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to recreate Surrender lines?',TRUE) THEN BEGIN
                          PaymentsRec.RESET;
                          PaymentsRec.SETRANGE("Imprest Memo No","Imprest Memo No");
                          PaymentsRec.SETRANGE("Payment Type",PaymentsRec."Payment Type"::Surrender);
                          IF PaymentsRec.FINDSET THEN
                            ERROR('Kindly confirm surrender Number %1 the surrenders exists',PaymentsRec."No.");
                          PaymentPost.CreateSurrender("Imprest Memo No","Cheque No");
                        END;
                    end;
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";
        Text001: Label 'Kindly consult the System administrator to give you the relevant permissions';
        PaymentPost: Codeunit "Payments-Post";
        PaymentsPosting: Codeunit "Payments-Post";
        PaymentsRec: Record Payments;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::"Warrant Voucher";
    end;
}
