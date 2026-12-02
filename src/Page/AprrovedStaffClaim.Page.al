page 57109 "Aprroved Staff Claim"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Staff Claim"), Posted = const(false), Status = const(Released));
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
                    Enabled = true;
                    Editable = true;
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
                    Visible = false;
                    Editable = false;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                    TableRelation = "Bank Account";
                }
                field("Bank Name"; "Bank Name")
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
                field("Payment Narration"; "Payment Narration")
                {
                    Enabled = banked = TRUE;
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Staff Claim Payment Mode"; "Staff Claim Payment Mode")
                {
                    Enabled = banked = TRUE;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                    MultiLine = true;
                }
                field("Reopened by"; "Reopened by")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = true;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = true;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = true;
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Department Code"; "Department Code")
                {
                    Editable = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                }
                field("Job Task No"; "Job Task No")
                {
                }
                field("Job Name"; "Job Name")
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
                field(Select; Select)
                {
                }
                field("Archive Document"; "Archive Document")
                {
                }
            }
            part(Control1000000021; "Staff Claim Lines")
            {
                SubPageLink = No = field("No.");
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
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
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
        area(Processing)
        {
            group(Action1000000046)
            {
                Caption = 'F&unctions';
                Image = Action;
                separator(Action1000000043)
                {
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
                        REPORT.RUN(57011,TRUE,TRUE,Rec)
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
                        TESTFIELD("Reasons to Reopen");
                        Usersetup.GET(USERID);
                        Usersetup.TESTFIELD(Usersetup."Reopen Document",Usersetup."Reopen Document"=TRUE);
                        TESTFIELD("Reasons to Reopen");
                        IF NOT CONFIRM('Are you sure you want to Re-Open this document?', TRUE) THEN BEGIN
                          ERROR('Document not Re-Opened!');
                          END;
                          Status:=Status::Open;
                          "Reopened by":=USERID;
                          MODIFY;
                          MESSAGE('Re-Opened Successfully!');
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                          //ReleasePurchDoc.ReopenPV(Rec);
                    end;
                }
                separator(Action1000000036)
                {
                }
                action("Banked Staff Claim")
                {
                    Promoted = true;
                    Enabled = banked = FALSE;
                    PromotedIsBig = true;
                    Image = SendTo;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Payments.RESET;
                        Payments.SETRANGE("No.","No.");
                        //Payments.SETRANGE(Select,TRUE);
                        Payments.SETRANGE("Payment Type",Payments."Payment Type"::"Staff Claim");
                        Payments.SETRANGE(banked,FALSE);
                        IF Payments.FIND('-') THEN BEGIN
                          REPEAT
                             Payments.banked:=TRUE;
                             Payments.MODIFY(TRUE);
                            UNTIL Payments.NEXT=0;
                        END;
                        MESSAGE('Banked Successfully');
                    end;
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
                    Enabled = banked = TRUE;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        TESTFIELD("Paying Bank Account");
                        TESTFIELD(Job);
                        TESTFIELD("Job Task No");
                        TESTFIELD("Staff Claim Payment Mode","Staff Claim Payment Mode"::"Payment Voucher");
                        PaymentsPost.PostStaffClaims(Rec);
                        //Commitment.FnCommitStaffClaim(Rec);

                        //Commented to avooid double posting to Employees account
                    end;
                }
                action("Process Payments")
                {
                    Caption = 'Process Payment Voucher';
                    Promoted = true;
                    Visible = false;
                    Image = Payment;

                    trigger OnAction()
                    begin
                        //add pv from claims
                        //added on 27/04/2017
                        Usersetup.GET(USERID);
                        Usersetup.TESTFIELD(Usersetup."Process Claims",Usersetup."Process Claims"=TRUE);
                        IF CONFIRM(Text004,FALSE,"No.") THEN BEGIN
                        IF "Payment processed"=FALSE THEN
                        BEGIN
                            Claimheaders.RESET;
                            Claimheaders.SETRANGE(Claimheaders."No.","No.");
                            IF Claimheaders.FIND('-') THEN
                            BEGIN

                              //get the no. series
                              CashMgt.RESET;
                              IF CashMgt.FIND('-') THEN
                              BEGIN
                                  Noseries := CashMgt."PV Nos";
                              END;

                              pvheaders.INIT;
                              pvheaders."No.":=NoSeriesMgt.GetNextNo(Noseries, pvheaders.Date);
                              pvheaders.Project:=Project;
                              pvheaders."Project Description":="Project Description";
                              pvheaders.Date:=TODAY;
                              pvheaders."Created By":=USERID;
                              pvheaders.Payee:=Payee;
                              pvheaders."On behalf of":=Claimheaders."Account Name";
                              pvheaders."Payment Narration":="Payment Narration";
                              pvheaders."Shortcut Dimension 1 Code":="Shortcut Dimension 1 Code";
                              pvheaders."Shortcut Dimension 2 Code":="Shortcut Dimension 2 Code";
                              pvheaders."Shortcut Dimension 3 Code":="Shortcut Dimension 3 Code";
                              pvheaders."Created By" := USERID;
                              pvheaders.INSERT;
                              Claimlines.RESET;
                              Claimlines.SETRANGE(Claimlines.No,Claimheaders."No.");
                              IF Claimlines.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  pvlines.INIT;
                                  pvlines.No := pvheaders."No.";
                                  pvlines."Line No" := Claimlines."Line No";
                                  pvlines.Type:='VENDOR D';
                                  pvlines."Account Type":=Claimheaders."Account Type";
                                  pvlines."Account No":=Claimheaders."Account No.";
                                  pvlines.VALIDATE("Account No");
                                  pvlines."Account Name":=Claimheaders."Account Name";
                                  pvlines."Applies to Doc. No":=Claimheaders."No.";
                                  pvlines.Amount:=Claimlines.Amount;
                                  pvlines.VALIDATE(Amount);
                                  pvlines."Net Amount":=Claimlines.Amount;
                                  pvlines."Vote Item":=Claimlines.FnGetVoteItem();
                                  pvlines.VALIDATE("Vote Item");
                                        pvlines.INSERT;
                                UNTIL Claimlines.NEXT=0;
                              END;
                              pvheaders."Payment processed":=TRUE;
                              Claimheaders."Payment processed":=TRUE;
                              Claimheaders.MODIFY;
                              END;
                             MESSAGE('Payment voucher for the staff calim No. %1 has been processed, Kindly send it for approval',"No.");
                        END ELSE
                        ERROR('The payment for claim No. %1 has already been processed.',Claimheaders."No.");
                        END;
                    end;
                }
                action("Process Petty Cash Voucher")
                {
                    Caption = 'Process Petty Cash Voucher';
                    Promoted = true;
                    Enabled = banked = TRUE;
                    Image = Payment;

                    trigger OnAction()
                    begin
                        //process Petty Cash VOucher for Claims
                        //added on 05/October/2021...Fred
                        TESTFIELD("Staff Claim Payment Mode","Staff Claim Payment Mode"::"Petty Cash");
                        Usersetup.GET(USERID);
                        Usersetup.TESTFIELD(Usersetup."Process Claims",Usersetup."Process Claims"=TRUE);
                        IF CONFIRM(Text005,FALSE,"No.") THEN BEGIN
                        IF "Payment processed"=FALSE THEN
                        BEGIN
                            Claimheaders.RESET;
                            Claimheaders.SETRANGE(Claimheaders."No.","No.");
                            IF Claimheaders.FIND('-') THEN
                            BEGIN

                              //get the no. series
                              CashMgt.RESET;
                              IF CashMgt.FIND('-') THEN
                              BEGIN
                                  Noseries := CashMgt."Petty Cash Nos";
                              END;

                              pvheaders.INIT;
                              pvheaders."No.":=NoSeriesMgt.GetNextNo(Noseries, pvheaders.Date);
                        //      pvheaders.Project:=Project;
                        //      pvheaders."Project Description":="Project Description";
                              pvheaders."Payment Type":=pvheaders."Payment Type"::"Petty Cash";
                              pvheaders.Date:=TODAY;
                              pvheaders."Created By":=USERID;
                              pvheaders.Payee:=Claimheaders.Payee;
                              pvheaders."Account Type":=Claimheaders."Account Type";
                              pvheaders."Account No.":=Claimheaders."Account No.";
                              pvheaders."Account Name":=Claimheaders."Account Name";
                              pvheaders."On behalf of":=Claimheaders."Account Name";
                              pvheaders."Payment Narration":=Claimheaders."Payment Narration";
                              pvheaders."Department Code":=Claimheaders."Department Code";
                              pvheaders."Department Name":=Claimheaders."Department Name";
                              pvheaders.Job:=Claimheaders.Job;
                              pvheaders.Project:=Claimheaders.Project;
                              pvheaders."Job Name":=Claimheaders."Job Name";
                              pvheaders."Job Task No":=Claimheaders."Job Task No";
                              pvheaders."Job Task No.":=Claimheaders."Job Task No.";
                              pvheaders."Shortcut Dimension 1 Code":="Shortcut Dimension 1 Code";
                              pvheaders."Shortcut Dimension 2 Code":="Shortcut Dimension 2 Code";
                              pvheaders."Shortcut Dimension 3 Code":="Shortcut Dimension 3 Code";
                              pvheaders."Created By" := USERID;
                              pvheaders.INSERT;
                              //  PCV Lines
                              Claimlines.RESET;
                              Claimlines.SETRANGE(Claimlines.No,Claimheaders."No.");
                              IF Claimlines.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  pvlines.INIT;
                                  pvlines.No := pvheaders."No.";
                                  pvlines."Line No" := Claimlines."Line No";
                                  pvlines.Description:=Claimlines.Description;
                                  pvlines."Account Type":=Claimlines."Account Type";
                                  pvlines."Account No":=Claimlines."Account No";
                                  pvlines."Account Name":=Claimlines."Account Name";
                                  //pvlines.Type:='VENDOR D';
                                  //pvlines."Account Type":=Claimheaders."Account Type";
                                  //pvlines."Account No":=Claimheaders."Account No.";
                                  //pvlines."Account Name":=Claimheaders."Account Name";
                                  //pvlines.Description:="Payment Narration";
                                  //pvlines."Applies to Doc. No":=Claimheaders."No.";
                                  pvlines.Amount:=Claimlines.Amount;
                                  pvlines."Net Amount":=Claimlines.Amount;
                                        pvlines.INSERT;
                                UNTIL Claimlines.NEXT=0;
                              END;
                              pvheaders."Payment processed":=TRUE;
                              Claimheaders."Payment processed":=TRUE;
                              Claimheaders.Posted:=TRUE;
                              Claimheaders.MODIFY;
                              END;
                             MESSAGE('Petty Cash voucher for the staff calim No. %1 has been processed, Kindly send it for approval',"No.");
                             PAGE.RUN(57017, pvheaders);
                        END ELSE
                        ERROR('The payment for claim No. %1 has already been processed.',Claimheaders."No.");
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
        Payments: Record Payments;
        Commitment: Codeunit "Procurement Processing";
        Purch: Record Payments;
        Usersetup: Record "User Setup";
        Text004: Label 'Are you sure you want to process a payment voucher for staff claim No. %1?';
        Text005: Label 'Are you sure you want to process a petty cash voucher for staff claim No. %1?';
        pvlines: Record "PV Lines";
        pvheaders: Record Payments;
        Claimlines: Record "PV Lines";
        Claimheaders: Record Payments;
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Noseries: Code[20];
        ReopenStaff: Codeunit Payments;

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
        "Payment Type":="Payment Type"::"Staff Claim";
        "Account Type":="Account Type"::Customer;
    end;
}
