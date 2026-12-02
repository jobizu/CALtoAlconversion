page 75072 "Approved Purchase Req Card"
{
    Editable = true;
    Caption = 'Project Purchase Requisition';
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Purchase Requisition"));
    PageType = Document;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Requester ID"; "Requester ID")
                {
                    Editable = false;
                }
                field("Request-By No."; "Request-By No.")
                {
                    Editable = false;
                }
                field("Request-By Name"; "Request-By Name")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                    Editable = false;
                }
                field("Due Date"; "Due Date")
                {
                }
                field(Description; Description)
                {
                    Caption = 'Procurement Tittle';
                }
                field("Approved Requisition Amount"; "Approved Requisition Amount")
                {
                    Editable = false;
                }
                field("Process Type"; "Process Type")
                {
                }
                field("Purchase Type"; "Purchase Type")
                {
                    Visible = false;
                }
                field("Procurement Officer"; "Assigned User ID")
                {
                    Caption = 'Procurement Officer';
                }
                field(Status; Status)
                {
                    Visible = true;
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Department Name"; "Department Name")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Project Name"; "Project Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Visible = false;
                }
                field("No. of Archived Versions"; "No. of Archived Versions")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                    Editable = false;
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Procurement Plan Item Descript"; "Procurement Plan Item Descript")
                {
                    Caption = 'Procurement Plan Item Description';
                    Visible = false;
                    Editable = false;
                }
                field("General Item Category"; "General Item Category")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Item Category"; "Item Category")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Item Category Description"; "Item Category Description")
                {
                    Visible = false;
                }
                field(Job; Job)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Job Name"; "Job Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                    Editable = false;
                }
            }
            part(PurchLines; "Purchase Requisition Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = PurchLines;
                Visible = false;
            }
            part(Control1906354007; "Approval FactBox")
            {
                SubPageLink = "Table ID" = const(38), "Document Type" = field("Document Type"), "Document No." = field("No.");
                Visible = false;
            }
            part(Control3; "Purchase Line FactBox")
            {
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Line No." = field("Line No.");
                Provider = PurchLines;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action61)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action129)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(Action220)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Purchase Requisition","No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action65)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
            }
            group(Action1000000015)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Visible = false;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);*/
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Visible = false;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                    end;
                }
            }
            group(Action13)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                separator(Action73)
                {
                }
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Promoted = true;
                    Enabled = false;
                    Image = ReleaseDoc;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action138)
                {
                    Caption = 'Re&open';
                    Enabled = false;
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action611)
                {
                }
            }
            group(Action15)
            {
                Caption = 'Approval';
                Image = Approval;
            }
            group(Action19)
            {
                Caption = 'Print';
                Image = Print;
                action(Action82)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*IF Status<>Status::Released THEN
                        ERROR(Text001);
                        IF Status=Status::Released THEN BEGIN
                        DocPrint.PrintPurchHeader(Rec);
                          END;*/

                        SETRANGE("No.","No.");
                        REPORT.RUN(50097,TRUE,TRUE,Rec)
                    end;
                }
                action("Initiate Procurement Method")
                {
                    Caption = 'Initiate Procurement Method';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = CreateSKU;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PurchHeader.RESET;
                        PurchHeader.SETRANGE("No.", "No.");
                        IF PurchHeader.FINDSET THEN BEGIN
                          Status:=Status::"In Progress";
                          MODIFY;
                          END;
                    end;
                }
                action("Create Procurement Method")
                {
                    Caption = 'Initiate Procurement Method';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CreateSKU;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        TESTFIELD("Assigned User ID");
                        TESTFIELD("Process Type");
                        IF NOT CONFIRM( 'Are you sure you want to initiate procurement process for this requisition',TRUE, "Document Type") THEN
                                ERROR('Procurement process Aborted');
                        //CALCFIELDS("Process Type");
                        ProcMethod.RESET;
                        ProcMethod.SETRANGE(ProcMethod.Code,"Process Type");
                        IF ProcMethod.FINDSET THEN BEGIN
                          /* PurchLines.RESET;
                          PurchLines.SETRANGE("Document No.","No.");
                          IF PurchLines.FINDSET THEN BEGIN
                         REPEAT
                            IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFQ THEN
                              BEGIN
                                Procurement.GenerateRFQ(PurchLines);
                               END;
                               IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFP THEN
                              BEGIN
                                Procurement.GenerateRFQ(PurchLines);
                               END;
                                IF ProcMethod."Process Type"=ProcMethod."Process Type"::Direct THEN
                              BEGIN
                                Procurement.GenerateDirect(PurchLines);
                               END;
                               UNTIL PurchLines.NEXT=0;
                        END;*/
                        PurchHeader.RESET;
                        PurchHeader.SETRANGE("No.", "No.");
                        IF PurchHeader.FINDSET THEN BEGIN
                          Status:=Status::"In Progress";
                          MODIFY;
                          END;
                         PurchHeader.RESET;
                          PurchHeader.SETRANGE("No.","No.");
                          IF PurchHeader.FINDSET THEN BEGIN
                         //REPEAT
                            IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFQ THEN
                              BEGIN
                                Procurement.GenerateRFQDoc(PurchHeader);
                               END;
                               IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFP THEN
                              BEGIN
                                Procurement.GenerateRFQDoc(PurchHeader);
                               END;
                                IF ProcMethod."Process Type"=ProcMethod."Process Type"::Direct THEN
                              BEGIN

                                Procurement.GenerateDirectDOC(PurchHeader);
                               END;
                               IF ProcMethod."Process Type"=ProcMethod."Process Type"::Tender THEN
                              BEGIN

                                Procurement.GenerateOpenTenderDOC(PurchHeader);
                               END;
                              // UNTIL PurchHeader.NEXT=0
                        END;

                        END;
                        /*
                        //function to send email notification
                        Email2:=CompanyInfo."Administrator Email";
                        Usersetup.RESET;
                        Usersetup.SETRANGE("User ID","Assigned User ID");
                        IF Usersetup.FIND('-') THEN BEGIN
                             Body:= 'You have been assigned a procurement Requisition. Kindly login to Microsoft Dynamics NAV to Action.';

                                    SMTP.CreateMessage('NACOSTI',Email2,
                                    Usersetup."E-Mail",'PRQ '+'No: '+"No.",
                                    'Dear '+Usersetup."User ID"+',<BR><BR>'+
                                     Body
                                    ,TRUE);

                                    SMTP.AppendBody('<BR><BR>Kind Regards,'+'<BR><BR>Procurement Department.<BR>'+'<BR>');
                                    SMTP.Send();
                        END;
                        */
                        "Archive Requisitions":=TRUE;
                        MODIFY;
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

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
                action("Notify Procurement Officer")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Apply;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PurchHeader.RESET;

                        Email2:=CompanyInfo."Administrator Email";
                        Usersetup.RESET;
                        Usersetup.SETRANGE("User ID","Assigned User ID");
                        IF Usersetup.FIND('-') THEN BEGIN
                             Body:= 'You have been assigned a procurement Requisition. Kindly login to Microsoft Dynamics NAV to Action.';

                                    SMTP.Create(Usersetup."E-Mail", 'PRQ '+'No: '+"No.", 'Dear '+Usersetup."User ID"+',<BR><BR>'+
                                     Body, TRUE);

                                    SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Supply Chain Department.<BR>'+'<BR>');
                                    if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                        Error(GetLastErrorText());
                        END;

                        MESSAGE('Notified Successfully');
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ChangeExchangeRate: Page "Change Exchange Rate";
        CopyPurchDoc: Report "Copy Purchase Document";
        MoveNegPurchLines: Report "Move Negative Purchase Lines";
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
        ArchiveManagement: Codeunit ArchiveManagement;
        JobQueueVisible: Boolean;
        PurchSetupRec: Record "Purchases & Payables Setup";
        ItemJnlTemplate: Record "Item Journal Template";
        ItemJnlBatch: Record "Item Journal Batch";
        ItemJnlLine: Record "Item Journal Line";
        StoreReqHeader: Record "Purchase Header";
        StoreReqLine: Record "Purchase Line";
        ItemGnl: Record "Item Journal Line";
        RequisitionLine: Record "Purchase Line";
        Linenumber: Integer;
        Req: Record "Purchase Header";
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        AvailableBudget: Decimal;
        Text001: Label 'You can only print a fully approved purchase requisition.';
        Procurement: Codeunit "Procurement Processing";
        ProcMethod: Record "Procurement Method";
        PurchLines: Record "Purchase Line";
        PurchHeader: Record "Purchase Header";
        Usersetup: Record "User Setup";
        Body: Code[150];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        CompanyInfo: Record "Company Information";
        Email2: Code[50];
        ProcRequest: Record "Procurement Request";

    local procedure Post(PostingCodeunitID: Integer)
    begin
        SendToPosting(PostingCodeunitID);
        IF "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" THEN
          CurrPage.CLOSE;
        CurrPage.UPDATE(FALSE);
    end;

    local procedure ApproveCalcInvDisc()
    begin
        //CurrPage.PurchLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure BuyfromVendorNoOnAfterValidate()
    begin
        IF GETFILTER("Buy-from Vendor No.") = xRec."Buy-from Vendor No." THEN
          IF "Buy-from Vendor No." <> xRec."Buy-from Vendor No." THEN
            SETRANGE("Buy-from Vendor No.");
        CurrPage.UPDATE;
    end;

    local procedure PurchaserCodeOnAfterValidate()
    begin
        //CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PaytoVendorNoOnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        //CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        //CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        //CurrPage.UPDATE;
    end;

    local procedure CurrencyCodeOnAfterValidate()
    begin
        //CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure Prepayment37OnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        //JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        //HasIncomingDocument := "Incoming Document Entry No." <> 0;
        //SetExtDocNoMandatoryCondition;
        //OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        IF UserMgt.GetPurchasesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetPurchasesFilter);
          FILTERGROUP(0);
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        /*
        //KUGUN-Calc Avaliable Budget
        SETRANGE("Date Filter",0D,"Order Date");
        CALCFIELDS("Budgeted Amount","Actual Budget Costs","Budget Commitments");

        "Remaining Budget":="Budgeted Amount"-("Actual Budget Costs"+"Budget Commitments");
        //End KUGUN-Calc Avaliable Budget
        */
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetPurchasesFilter;
        "Requisition Type":="Requisition Type"::Project;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(ConfirmDeletion);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        //CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    end;
}
