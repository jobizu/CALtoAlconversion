page 57029 "Approved Imprest Surrender"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Surrender), Status = filter(Released), Posted = const(false), Surrendered = const(false));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                    Visible = false;
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Imprest Issue Doc. No"; "Imprest Issue Doc. No")
                {
                    Editable = false;
                }
                field("Reference No."; "Reference No.")
                {
                    Visible = false;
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
                field(Payee; Payee)
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                    MultiLine = true;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Program Name';
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Division Name"; "Division Name")
                {
                    Caption = 'Location Name';
                    Visible = false;
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Actual Amount Spent"; "Actual Amount Spent")
                {
                    Editable = false;
                }
                field("Cash Receipt Amount"; "Cash Receipt Amount")
                {
                    Editable = false;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = true;
                }
                field(Job; Job)
                {
                    Editable = false;
                }
                field("Job Task No"; "Job Task No")
                {
                    Editable = true;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Visible = false;
                }
                field("Archive Document"; "Archive Document")
                {
                }
            }
            part(Control1000000017; "Imprest Surrender Lines")
            {
                SubPageLink = No = field("No.");
                Editable = true;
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
        area(Navigation)
        {
            group(Action1000000042)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action1000000041)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(56000), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Dimensions)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(Action1000000019)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"staff Claims","No.");
                        ApprovalEntries.RUN;
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action1000000040)
            {
                Caption = 'F&unctions';
                Image = Action;
                separator(Action1000000037)
                {
                }
            }
            group(Action1000000036)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000035)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);


                        SETRANGE("No.","No.");
                        REPORT.RUN(57005,TRUE,TRUE,Rec)
                    end;
                }
            }
            group(Action1000000034)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1000000033)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action1000000032)
                {
                    Caption = 'Re&open';
                    Promoted = true;
                    Image = ReOpen;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        TESTFIELD("Reasons to Reopen");
                        IF NOT CONFIRM('Are you sure you want to Re-Open this document?', TRUE) THEN BEGIN
                          ERROR('Document not Re-Opened!');
                          END;
                          ReOpenPayment.PerformManualReopen(Rec);
                    end;
                }
                separator(Action1000000031)
                {
                }
            }
            group(Action1000000030)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Caption = 'P&ost';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        usersetup.GET(USERID);
                        IF usersetup."post surrender"=FALSE THEN
                        ERROR('You do not have sufficient rights to Post An Imprest Surrender! Please! contact System Administrator for Assistance.');
                        PaymentPost."Post ImprestSurrender"(Rec);

                        Committment.ImprestUnCommittment(Rec);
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

    var
        PaymentPost: Codeunit "Payments-Post";
        ShowAttach: Boolean;
        Committment: Codeunit "Procurement Processing";
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        usersetup: Record "User Setup";
        ReOpenPayment: Codeunit Payments;

    trigger OnOpenPage()
    begin
        ShowAttach:=OpenEntries(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        ShowAttach:=OpenEntries(Rec);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::Surrender;
        "Account Type":="Account Type"::Customer;
        "Imprest Type":="Imprest Type"::"Project Imprest";
        "Created By":=USERID;
    end;
}
