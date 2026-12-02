page 75345 "IFP Tender Committee Card"
{
    SourceTable = "IFS Tender Committee";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Committee Type"; "Committee Type")
                {
                }
                field("IFP Code"; "IFP Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Appointment Effective Date"; "Appointment Effective Date")
                {
                }
                field("Appointing Authority"; "Appointing Authority")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Road Code"; "Road Code")
                {
                    Visible = false;
                }
                field("Road Section No."; "Road Section No.")
                {
                    Visible = false;
                }
                field("Measurement Sheets"; "Measurement Sheets")
                {
                    Visible = false;
                }
                field(Duration; Duration)
                {
                    Caption = 'Committe Duration(Days)';
                }
                field("Opening Time"; "Opening Time")
                {
                }
                field("Raised By"; "Raised By")
                {
                }
                field(Name; Name)
                {
                }
                field("Staff Id"; "Staff Id")
                {
                }
                field(Designation; Designation)
                {
                }
                field("Primary Region"; "Primary Region")
                {
                    Visible = false;
                }
                field("Primary Directorate"; "Primary Directorate")
                {
                }
                field("Primary Department"; "Primary Department")
                {
                }
                field("Min Required No. of Members"; "Min Required No. of Members")
                {
                }
                field("Actual No. of Committee Memb"; "Actual No. of Committee Memb")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control23; "IFS Tender Committee Member")
            {
                SubPageLink = "Document No." = field("Document No."), "Committee Type" = field("Committee Type");
                Caption = 'Committee Members';
            }
        }
        area(FactBoxes)
        {
            systempart(Control19; Outlook)
            {
            }
            systempart(Control20; Notes)
            {
            }
            systempart(Control21; MyNotes)
            {
            }
            systempart(Control22; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action45)
            {
                Caption = 'IFP';
                Image = Order;
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "Document No." <> '';
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        //ShowDocDim;
                        //CurrPage.SAVERECORD;
                    end;
                }
                action(Approvals)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        WorkflowsEntriesBuffer: Record "Workflows Entries Buffer";
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Action42)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "No." = field("Document No.");
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category8;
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
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
                action("Appointment Letter")
                {
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Report;
                }
            }
        }
        area(Processing)
        {
            group(Action38)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ToolTip = 'Reject the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ToolTip = 'Delegate the requested changes to the substitute approver.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action33)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    ToolTip = 'Release the document to the next stage of processing. When a document is released, it will be included in all availability calculations from the expected receipt date of the items. You must reopen the document before you can make changes to it.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "Approval Status" = "Approval Status"::open;
                    PromotedIsBig = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        ReleasePurchDoc.ReleaseTenderCommitte(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "Approval Status" <> "Approval Status"::Open;
                    Image = ReOpen;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        ReleasePurchDoc.ReopenTenderCommitte(Rec);
                    end;
                }
            }
            group(Action51)
            {
                Caption = 'F&unctions';
                Image = Action;
                action("Appoint & Notify Appointees")
                {
                    Promoted = true;
                    Enabled = "Approval Status" = "Approval Status"::released;
                    PromotedIsBig = true;
                    Image = SendMail;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        NoOfMembers:=0;
                        ProcCommType.RESET;
                        ProcCommType.SETRANGE("Committee Type","Committee Type");
                        IF ProcCommType.FINDSET THEN BEGIN
                          /*IfsCommitteMembers.RESET;
                          IfsCommitteMembers.SETRANGE("Committee Type","Committee Type");
                          IfsCommitteMembers.SETRANGE("Document No.","Document No.");
                          IF IfsCommitteMembers.FINDSET THEN BEGIN
                            REPEAT
                            NoOfMembers+=1;
                           UNTIL IfsCommitteMembers.NEXT=0;
                          END;*/
                          ProcCommType.CALCFIELDS(ProcCommType."Min. No. of Members");
                          CALCFIELDS("Actual No. of Committee Memb");
                          MESSAGE('%1',"Actual No. of Committee Memb");
                          IF "Actual No. of Committee Memb" < ProcCommType."Min. No. of Members" THEN
                            ERROR('The appointed members should be more than the allowed minimum no of members %1',ProcCommType."Min. No. of Members");
                          END;

                        Procurement.FnSendTenderCommitteNotification(Rec);
                    end;
                }
                action("Committee Functions")
                {
                    RunObject = page "Procurement Committee Function";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Visible = false;
                    Image = WorkCenterLoad;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        //Procurement.FnSendTenderCommitteNotification(Rec);
                    end;
                }
                action("Create Imprest Memo")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Invoice;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Rec.TESTFIELD("Imprest Created",FALSE);
                        CreateMemo(Rec);
                    end;
                }
                action("Document Sources")
                {
                    RunObject = page "IFS Tender Document Source";
                    RunPageLink = "Document No." = field("IFS Code");
                    Promoted = true;
                    Visible = false;
                    Image = Document;
                    PromotedCategory = Category4;
                }
            }
            group(Action49)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        IF CustomApprovalsMgmt.CheckTenderCommitteApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendTenderCommitteForApproval(Rec);

                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        CustomApprovalsMgmt.OnCancelTenderCommitteApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
            }
            action(Print)
            {
                Ellipsis = true;
                Caption = '&Print';
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("Document No.","Document No.");;
                    REPORT.RUN(70048,TRUE,TRUE,Rec);
                end;
            }
            action("Non Association Form")
            {
                Ellipsis = true;
                Caption = 'Non Association Form';
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("Document No.","Document No.");;
                    REPORT.RUN(70048,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    var
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        Procurement: Codeunit "Procurement Processing";
        ShowWorkflowStatus: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        PRN: Record "Purchase Header";
        ProcCommType: Record "Procurement Committee Types";
        IfsCommitteMembers: Record "IFS Tender Committee Member";
        NoOfMembers: Integer;

    local procedure CreateMemo(IFSCommitte: Record "IFS Tender Committee")
    var
        ImprestReq: Record "Imprest Memo";
        ImprestLines: Record "Imprest Lines";
        IFSCommitteMembers: Record "IFS Tender Committee Member";
        Text001: Label 'The Imprest  Memo %1 has  been created succesfully';
        Text002: Label 'There are no participants who qualify for imprest';
        UserSetup: Record "User Setup";
        Email: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Email2: Text[250];
        CompInfo: Record "Company Information";
        EmailHOD: Text;
        ImprestOther: Decimal;
        CashMgt: Record "Cash Management Setup";
        SMTPT: Record "Email Account" temporary;
        smtptScenario: Codeunit "Email Scenario";
        ProjectMembers: Record "Project Members";
        ImpNo: Code[30];
        NoSeriesManagement: Codeunit "No. Series";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
          ImpNo:='';
        //create memo
               ImprestReq.INIT;
               CashMgt.GET;
               CashMgt.TESTFIELD("Imprest Memo Nos");
               if ImpNo = '' then begin
                   CashMgt."Imprest Memo Nos" := CashMgt."Imprest Memo Nos";
                   if NoSeriesManagement.AreRelated(CashMgt."Imprest Memo Nos", CashMgt."Imprest Memo Nos") then
                       CashMgt."Imprest Memo Nos" := CashMgt."Imprest Memo Nos";
                   ImpNo := NoSeriesManagement.GetNextNo(CashMgt."Imprest Memo Nos", 0D);
               end else
                   NoSeriesManagement.TestManual(CashMgt."Imprest Memo Nos");
               ImprestReq."No.":=ImpNo;
               ImprestReq."Document Type":=ImprestReq."Document Type"::"Imprest Memo";
               ImprestReq."Imprest No.":=ImprestReq."No.";
                         ImprestReq."User ID":=USERID;
               UserSetup.RESET;
               UserSetup.SETRANGE("User ID",USERID);
               IF UserSetup.FINDSET THEN BEGIN
                 ImprestReq.Requestor:=UserSetup."User Employee No.";
               END;
               ImprestReq.VALIDATE(Requestor);
               ImprestReq.Date:=TODAY;
               ImprestReq."Start Date":=IFSCommitte."Appointment Effective Date";
               ImprestReq."No. of days":=IFSCommitte.Duration;
               ImprestReq."Imprest Naration":=IFSCommitte.Location;
               ImprestReq."Global Dimension 1 Code":=IFSCommitte."Primary Region";
               ImprestReq."Global Dimension 2 Code":=IFSCommitte."Primary Department";
               ImprestReq.Subject:=IFSCommitte.Description;
               ImprestReq.INSERT;

             //Team Members
                 IFSCommitteMembers.RESET;
                 IFSCommitteMembers.SETRANGE("Document No.",IFSCommitte."Document No.");
                 IFSCommitteMembers.SETFILTER("Total Amount",'>%1',0);
                 IF IFSCommitteMembers.FINDSET THEN BEGIN
                 REPEAT
                       ProjectMembers.INIT;
                       ProjectMembers."Imprest Memo No.":=ImprestReq."No.";
                       ProjectMembers."Work Type":=IFSCommitteMembers.Destination;
                       ProjectMembers."Type of Expense":=IFSCommitteMembers.Type;
                       ProjectMembers."No.":=IFSCommitteMembers."Member No.";
                        //ProjectMembers.VALIDATE("No.");

                       ProjectMembers."Time Period":=IFSCommitteMembers."No. of Days";
                       ProjectMembers.VALIDATE("Work Type");
                       ProjectMembers.VALIDATE("Time Period");
                       ProjectMembers.INSERT;
                 //notify every employee
                 /*
                         UserSetup.RESET;
                         UserSetup.SETRANGE("Employee No.",TrainingPart."Employee Code");
                         IF UserSetup.FINDSET THEN BEGIN
                             Email:=UserSetup."E-Mail";
                             //send notification email
                             SMTPT.GET;
                             Email2:=SMTPT."Email Sender Address";
                             Body:='IMPREST MEMO FOR'+TrainingRequest.Description;
                             SMTP.CreateMessage('IMPREST MEMO',Email2,
                             Email,'Training  '+'No: '+TrainingRequest.Code,
                             'Dear '+UserSetup."Employee Name"+',<BR><BR>'+'This is to bring to your attention regarding the creation of an imprest memo relating to the training'+
                             ' '+TrainingRequest.Description+' '+'</b> kindly login to'
                             ,TRUE);

                             SMTP.AddBCC(Email2);
                             SMTP.AppendBody('<BR><BR>Kind Regards,'+'<BR><BR>'+USERID+'<BR>'+'<BR>');
                             SMTP.Send();
                           END;
                           */
                       UNTIL IFSCommitteMembers.NEXT=0;
                   MESSAGE(Text001,ImprestReq."No.");
         PAGE.RUN(57033,ImprestReq);

         IFSCommitte."Imprest Created":=TRUE;
         IFSCommitte."Memo No.":=ImprestReq."No.";
         IFSCommitte.MODIFY(TRUE);

         END ELSE
         MESSAGE(Text002);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::IFP;
    end;
}
