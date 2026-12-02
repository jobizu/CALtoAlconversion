page 57003 "Approved Payment Voucher"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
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
                    Enabled = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Project; Project)
                {
                    Caption = 'Job No.';
                    Visible = false;
                    Editable = false;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                    Editable = true;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Visible = false;
                }
                field("Account Type"; "Account Type")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Visible = false;
                    Editable = true;
                }
                field("Account Name"; "Account Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                    Editable = true;
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                    Editable = true;
                }
                field("Cheque No"; "Cheque No")
                {
                    Editable = true;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Payee; Payee)
                {
                }
                field("On behalf of"; "On behalf of")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                    MultiLine = true;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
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
                field("Proc. Levy 0.03%"; "Proc. Levy 0.03%")
                {
                }
                field("VAT Wthheld six %"; "VAT Wthheld six %")
                {
                }
                field("Total Retention Amount"; "Total Retention Amount")
                {
                }
                field("Total Net Amount"; "Total Net Amount")
                {
                }
                field("Advance Recovery"; "Advance Recovery")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Archive Document"; "Archive Document")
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
                    Promoted = true;
                    Image = ReOpen;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        usersetup.GET(USERID);
                        usersetup.TESTFIELD(usersetup."Reopen Document",usersetup."Reopen Document"=TRUE);
                        TESTFIELD("Reasons to Reopen");
                        IF NOT CONFIRM('Are you sure you want to Re-Open this document?', TRUE) THEN BEGIN
                          ERROR('Document not Re-Open!');
                          END;
                        ReopenPV.PerformManualReopen(Rec);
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
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        PaymentsPost: Codeunit "Payments-Post";
        text0001: Label 'The customer Account Number Must have a value. Cannot be Empty.';
        ReopenPV: Codeunit Payments;
        usersetup: Record "User Setup";
        NetAmount: Boolean;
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
