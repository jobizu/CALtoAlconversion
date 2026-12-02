page 57132 "Processed Staff Claim"
{
    Editable = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Staff Claim"), Posted = const(true), "Payment processed" = const(true));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = true;
                }
                field(Project; Project)
                {
                    Caption = 'Job No.';
                    Enabled = true;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Project Description"; "Project Description")
                {
                    Enabled = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Enabled = true;
                }
                field("Job Task Name"; "Job Task Name")
                {
                }
                field(Date; Date)
                {
                    Enabled = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Payee; Payee)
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
                field("Total Amount"; "Total Amount")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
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
                    Editable = false;
                }
            }
            part(Control1000000021; "Staff Claim Lines")
            {
                SubPageLink = No = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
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
        }
        area(Processing)
        {
            group(Action1000000046)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Visible = false;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendPaymentsForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Visible = false;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);
                    end;
                }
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
                    Visible = false;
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
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Post(CODEUNIT::"Sales-Post (Yes/No)");

                        //PVPost."Post Payment Voucher"(Rec);
                        PaymentsPost.PostStaffClaims(Rec);
                    end;
                }
                action("Process Payments")
                {
                    Promoted = true;
                    Image = Payment;

                    trigger OnAction()
                    begin
                        //add pv from claims
                        //added on 27/04/2017
                        usersetup.GET(USERID);
                        usersetup.TESTFIELD(usersetup."Process Claims",usersetup."Process Claims"=TRUE);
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
                                  pvlines.Type:='CUSTOMER A';
                                  pvlines."Account Type":=Claimheaders."Account Type";
                                  pvlines."Account No":=Claimheaders."Account No.";
                                  pvlines."Account Name":=Claimheaders."Account Name";
                                  pvlines."Applies to Doc. No":=Claimheaders."No.";
                                  pvlines.Amount:=Claimlines.Amount;
                                  pvlines."Net Amount":=Claimlines.Amount;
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
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        PaymentsPost: Codeunit "Payments-Post";
        pvlines: Record "PV Lines";
        pvheaders: Record Payments;
        Claimlines: Record "PV Lines";
        Claimheaders: Record Payments;
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Noseries: Code[20];
        Text004: Label 'Are you sure you want to process a payment voucher for staff claim No. %1?';
        usersetup: Record "User Setup";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
