page 75332 "IFP Opening Register Card"
{
    SourceTable = "Bid Opening Register";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field("Opening Person 5"; "Opening Person 5")
                {
                }
                field(Description; Description)
                {
                }
                field("Primary Region"; "Primary Region")
                {
                    Editable = false;
                }
                field("Appointed Bid Opening Com"; "Appointed Bid Opening Com")
                {
                    Editable = true;
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                    Caption = 'Opening Date';
                }
                field("Bid Opening Start Time"; "Bid Opening Start Time")
                {
                    Caption = 'Opening Start Time';
                }
                field("Bid Opening Venue"; "Bid Opening Venue")
                {
                    Caption = 'Opening Venue';
                }
                field("Opening Person 1"; "Opening Person 1")
                {
                }
                field("Opening Person 2"; "Opening Person 2")
                {
                }
                field("Opening Person 3"; "Opening Person 3")
                {
                }
                field("Opening Person 4"; "Opening Person 4")
                {
                }
                field("Tender Bids Code"; "Tender Bids Code")
                {
                }
                field("Pre-bid Purchaser Code"; "Pre-bid Purchaser Code")
                {
                    Caption = 'Lead Procurement Officer';
                }
                field("Document Status"; "Document Status")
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
            part(Control28; "IFP Response Lines")
            {
                SubPageLink = "RFI Document No." = field("Opening Person 5"), "Document Status" = const(Opened);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action30)
            {
                action("Attendance Register")
                {
                    RunObject = page "Bid Opening Bidder Attendance";
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    Image = AllocatedCapacity;
                    PromotedCategory = Category4;
                }
                action("Bid Opening Tender Committee")
                {
                    RunObject = page "Bid Opening Tender Committee";
                    Caption = 'Opening  Committee';
                    RunPageLink = "Document No." = field(Code);
                    Promoted = true;
                    Image = TeamSales;
                    PromotedCategory = Category4;
                }
                action("Tender Opening Summary")
                {
                    RunObject = page "Tender Opening Summary Note";
                    Caption = 'Opening Summary';
                    RunPageLink = "Register ID" = field(Code);
                    Promoted = true;
                    Image = WIPEntries;
                    PromotedCategory = Process;
                }
                action(Print)
                {
                    Caption = 'Print Opening Register';
                    Promoted = true;
                    Visible = true;
                    Image = PrintAttachment;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        RFIResponse.RESET;
                        RFIResponse.SETRANGE("RFI Document No.","IFS Code");
                        REPORT.RUN(70049,TRUE,TRUE,RFIResponse);
                    end;
                }
                action("Print Minutes")
                {
                    Caption = 'Print Minutes';
                    Promoted = true;
                    Image = PrintAttachment;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        RESET;
                        SETRANGE(Code,Code);
                        REPORT.RUN(70100,TRUE,TRUE,Rec);
                    end;
                }
                action(Post)
                {
                    Promoted = true;
                    Image = PostDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ERROR('PostIFPOpeningRegister is not available: it was missing from the C/AL source.');
                    end;
                }
                action(AttachDocuments)
                {
                    Caption = 'Attach Document';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        DMSManagement.UploadTenderopeningregisterDocuments(Code,'Opening Register',RECORDID,"Primary Region");
                    end;
                }
                action("Unseal Bid")
                {
                    Promoted = true;
                    Image = OpenWorksheet;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        BidOpeningRegisterLine1: Record "Bid Opening Register Line";
                    begin
                        ERROR('UnsealIFP is not available: it was missing from the C/AL source.');
                    end;
                }
                action("Send Bid Opening Codes")
                {
                    Caption = 'Send Bid Opening Codes';
                    Promoted = true;
                    Image = OpenJournal;

                    trigger OnAction()
                    begin
                        Procurement.FnSendSecretCodeOnIFSBidOpening(Rec)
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
            }
            group(Action39)
            {
                Caption = 'Request Approval';
                Visible = false;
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
                        IF CustomApprovalsMgmt.CheckBidOpeningApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendBidOpeningForApproval(Rec);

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
                        CustomApprovalsMgmt.OnCancelBidOpeningApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
            }
        }
    }

    var
        Procurement: Codeunit "Procurement Processing";
        Text001: Label 'Do you want to post?';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        ShowWorkflowStatus: Boolean;
        DMSDocuments: Record "DMS Documents";
        DMSManagement: Codeunit "DMS Management";
        RFIResponse: Record "RFI Response";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type:=Type::Technical;
        //"Tender Number":="Tender Number"::"1";
    end;
}
