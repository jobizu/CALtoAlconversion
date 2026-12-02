page 57006 "Posted Payment Voucher"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Payment Voucher"), Posted = const(true), Status = const(Released));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Enabled = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Project; Project)
                {
                    Caption = 'Job No.';
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Visible = false;
                }
                field("Account Type"; "Account Type")
                {
                    Visible = false;
                }
                field("Account No."; "Account No.")
                {
                    Visible = false;
                }
                field("Account Name"; "Account Name")
                {
                    Visible = false;
                }
                field(Date; Date)
                {
                    Editable = true;
                }
                field("Pay Mode"; "Pay Mode")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Cheque No"; "Cheque No")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field(Payee; Payee)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("On behalf of"; "On behalf of")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Payment Narration"; "Payment Narration")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Total VAT Amount"; "Total VAT Amount")
                {
                }
                field("Total Witholding Tax Amount"; "Total Witholding Tax Amount")
                {
                }
                field("VAT Wthheld six %"; "VAT Wthheld six %")
                {
                }
                field("Total Retention Amount"; "Total Retention Amount")
                {
                }
                field("Advance Recovery"; "Advance Recovery")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Total Net Amount"; "Total Net Amount")
                {
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("Posting Date"; "Posting Date")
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
                    Visible = false;
                    Editable = false;
                }
            }
            group(Reversal)
            {
                field("Reasons for Reversal"; "Reasons for Reversal")
                {
                }
            }
            part(Control1000000021; "Posted PV Lines")
            {
                SubPageLink = No = field("No.");
                Editable = false;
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
        area(Navigation)
        {
            group(Action1000000051)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action1000000050)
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
                action(Action1000000048)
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
            group(Action1000000041)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000040)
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
                        REPORT.RUN(57000,TRUE,TRUE,Rec)
                    end;
                }
            }
            group(Action1000000039)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1000000038)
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
                action(Action1000000037)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                          //ReleasePurchDoc.ReopenPV(Rec);
                    end;
                }
                separator(Action1000000036)
                {
                }
            }
            group(Action1000000035)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Caption = 'P&ost';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Post(CODEUNIT::"Sales-Post (Yes/No)");

                        //PVPost."Post Payment Voucher"(Rec);
                        PaymentsPost."Post Payment Voucher"(Rec);
                    end;
                }
            }
            action(Action3)
            {
                Caption = '&Navigate';
                Promoted = true;
                Image = Navigate;
                PromotedCategory = Process;
                Scope = Repeater;

                trigger OnAction()
                var
                    Navigate: Page Navigate;
                    UserSetup: Record "User Setup";
                    GL: Record "G/L Entry";
                begin
                    Navigate.SetDoc(Date,"No.");
                    Navigate.RUN;
                end;
            }
            action("General Ledger Entries")
            {
                RunObject = page "General Ledger Entries";
                RunPageLink = "Document No." = field("No."), "Posting Date" = field("Cheque Date");
                Promoted = true;
                PromotedIsBig = true;
                Image = LedgerBook;
                PromotedCategory = Process;
            }
            action(ReverseTransaction)
            {
                Ellipsis = true;
                Caption = 'Reverse Transaction';
                ToolTip = 'Reverse a posted general ledger entry.';
                ApplicationArea = Basic, Suite;
                Image = ReverseRegister;
                Scope = Repeater;

                trigger OnAction()
                var
                    ReversalEntry: Record "Reversal Entry";
                    GL: Record "G/L Entry";
                begin
                    //check if receipt is allocated


                    CLEAR(ReversalEntry);
                    CALCFIELDS(Reversed);
                    GL.RESET;
                    GL.SETRANGE("Document No.","No.");
                    IF GL.FINDSET THEN BEGIN
                    IF Reversed THEN
                      ReversalEntry.AlreadyReversedEntry(TABLECAPTION,GL."Entry No.");
                    /*IF GL."Journal Batch Name" = '' THEN
                      ReversalEntry.TestFieldError;*/
                    GL.TESTFIELD("Transaction No.");
                    ReversalEntry.ReverseTransaction(GL."Transaction No.");
                    END;

                    //*****15.01.2020 Moving Reversed Document to Approved PV list
                    //Posted:=FALSE;
                    //MODIFY;
                    //MESSAGE('Posted %1', Posted);
                end;
            }
            action(DocAttach)
            {
                Caption = 'Attachments';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                Visible = true;
                Image = Attach;
                PromotedCategory = Category8;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    ////21.10.2019...Hunaina
                    Purch.RESET;
                    Purch.SETRANGE("No.","No.");
                    IF Purch.FINDSET THEN BEGIN
                    RecRef.GETTABLE(Purch);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;
                    END
                    ELSE
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;

                    /*RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUNMODAL;*/
                end;
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        PaymentsPost: Codeunit "Payments-Post";
        text0001: Label 'The customer Account Number Must have a value. Cannot be Empty.';
        Purch: Record Payments;
        pcv: Record "PV Lines";
        TotalAmount: Decimal;
        CashMgmtSetup: Record "Cash Management Setup";
        DMSManagement: Codeunit "DMS Management";
        ProcurementProcessing: Codeunit "Procurement Processing";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::"Payment Voucher";
        "Account Type":="Account Type"::Customer;
    end;
}
