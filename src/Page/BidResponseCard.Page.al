page 75253 "Bid Response Card"
{
    Caption = 'Purchase Quote';
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter(Quote));
    PageType = Document;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Approve,Request Approval,Print/Send,Quote,Release,Navigate';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Caption = 'Bid Response No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = Suite;
                    Importance = Promoted;
                    Visible = DocNoVisible;
                    Editable = false;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field("Document Date"; "Document Date")
                {
                    ToolTip = 'Specifies the date when the related document was created.';
                    ApplicationArea = Suite;
                    Editable = true;
                }
                field("Invitation For Supply No"; "Invitation For Supply No")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    Caption = 'Vendor Name';
                    ToolTip = 'Specifies the name of the vendor who delivers the products.';
                    ApplicationArea = Suite;
                    Importance = Promoted;
                    Editable = false;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        OnAfterValidateBuyFromVendorNo(Rec,xRec);
                        CurrPage.UPDATE;
                    end;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    Caption = 'Tax Registration (PIN) No.';
                }
                group(Control43)
                {
                    Caption = 'Buy-from';
                    field("Buy-from Address"; "Buy-from Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address of the vendor who delivered the items.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        QuickEntry = false;
                    }
                    field("Buy-from Address 2"; "Buy-from Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Specifies an additional part of the address of the vendor who delivered the items.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        QuickEntry = false;
                    }
                    group(Control79)
                    {
                        Visible = IsBuyFromCountyVisible;
                        field("Buy-from County"; "Buy-from County")
                        {
                            Caption = 'County';
                            ApplicationArea = Suite;
                            Importance = Additional;
                            QuickEntry = false;
                        }
                    }
                    field("Buy-from Post Code"; "Buy-from Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the post code of the vendor who delivered the items.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        QuickEntry = false;
                    }
                    field("Buy-from City"; "Buy-from City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city of the vendor who delivered the items.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        QuickEntry = false;
                    }
                    field("Buy-from Country/Region Code"; "Buy-from Country/Region Code")
                    {
                        Caption = 'Country/Region';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            IsBuyFromCountyVisible := FormatAddress.UseCounty("Buy-from Country/Region Code");
                        end;
                    }
                    field("Buy-from Contact No."; "Buy-from Contact No.")
                    {
                        Caption = 'Contact No.';
                        ToolTip = 'Specifies the number of contact person of the vendor who delivered the items.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                    }
                }
                field("Buy-from Contact"; "Buy-from Contact")
                {
                    Caption = 'Contact';
                    ToolTip = 'Specifies the contact person at the vendor who delivered the items.';
                    ApplicationArea = Suite;
                    Editable = "Buy-from Vendor No." <> '';
                }
                field("Bidder Type"; "Bidder Type")
                {
                }
                field("Joint Venture Partner"; "Joint Venture Partner")
                {
                }
                field("Invitation Notice Type"; "Invitation Notice Type")
                {
                }
                field("Bid Envelope Type"; "Bid Envelope Type")
                {
                }
                field("Tender Description"; "Tender Description")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Bidder Representative Name"; "Bidder Representative Name")
                {
                }
                field("Bidder Representative Desgn"; "Bidder Representative Desgn")
                {
                }
                field("Bidder Representative Address"; "Bidder Representative Address")
                {
                }
                field("Bidder Witness Name"; "Bidder Witness Name")
                {
                }
                field("Bidder Witness Designation"; "Bidder Witness Designation")
                {
                }
                field("Bidder Witness Address"; "Bidder Witness Address")
                {
                }
                field("Tender Document Source"; "Tender Document Source")
                {
                }
                field("Bid Charge Code"; "Bid Charge Code")
                {
                }
                field("Bid Charge (LCY)"; "Bid Charge (LCY)")
                {
                }
                field("Payment Reference No."; "Payment Reference No.")
                {
                }
                field("Posted Direct Income Voucher"; "Posted Direct Income Voucher")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("No. of Addendum Notices issued"; "No. of Addendum Notices issued")
                {
                }
                field("Last Addendum Notice No."; "Last Addendum Notice No.")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies whether the record is open, waiting to be approved, invoiced for prepayment, or released to the next stage of processing.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
            }
            part(PurchLines; "Bid Response Purchase Lines")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = Suite;
                Enabled = "Buy-from Vendor No." <> '';
                Editable = "Buy-from Vendor No." <> '';
                UpdatePropagation = Both;
            }
            group(Control10)
            {
                Caption = 'Confidential Business Questionnaire';
                field("Building/House No"; "Building/House No")
                {
                }
                field("Plot No"; "Plot No")
                {
                }
                field(Street; Street)
                {
                }
                field("Nature of Business"; "Nature of Business")
                {
                }
                field("Current Trade Licence No"; "Current Trade Licence No")
                {
                }
                field("Trade Licence Expiry Date"; "Trade Licence Expiry Date")
                {
                }
                field("Max Value of Business"; "Max Value of Business")
                {
                }
                field("Preferred Bank Account Code"; "Preferred Bank Account Code")
                {
                }
                field("Bankers Name"; "Bankers Name")
                {
                }
                field("Bankers Branch"; "Bankers Branch")
                {
                }
                field("KNTC Agent"; "KNTC Agent")
                {
                }
                field("Business Type"; "Business Type")
                {
                }
                field("Nominal Capital LCY"; "Nominal Capital LCY")
                {
                }
                field("Issued Capital LCY"; "Issued Capital LCY")
                {
                }
            }
            group(Control140)
            {
                Caption = 'Project Terms & Conditions';
                field("Works Category"; "Works Category")
                {
                }
                field("Planned Commencement Date"; "Planned Commencement Date")
                {
                }
                field("Priority Level"; "Priority Level")
                {
                }
                field("Commitments."; "Commitments.")
                {
                }
                field("Engineer Estimate (LCY)"; "Engineer Estimate (LCY)")
                {
                }
                field("Max Works Kickoff Duration"; "Max Works Kickoff Duration")
                {
                }
                field("Max Works Charter Duration"; "Max Works Charter Duration")
                {
                }
                field("Max Works Completion Duration"; "Max Works Completion Duration")
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field("Defects Liability Period"; "Defects Liability Period")
                {
                }
                field("Daily Liquidated Dam Unit Cost"; "Daily Liquidated Dam Unit Cost")
                {
                }
                field("Liquidated Damages Limit %"; "Liquidated Damages Limit %")
                {
                }
                field("Payment Retention %"; "Payment Retention %")
                {
                }
                field("Retention Amount Limit %"; "Retention Amount Limit %")
                {
                }
                field("Min Interim Certificate Amount"; "Min Interim Certificate Amount")
                {
                }
            }
            group(Control32)
            {
                Caption = 'Sourcing History';
                field("Pre-bid Register No."; "Pre-bid Register No.")
                {
                }
                field("Prebid Conference Date"; "Prebid Conference Date")
                {
                }
                field("Bid Opening Register No."; "Bid Opening Register No.")
                {
                    Caption = 'Bid Opening Register No. (Technical)';
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                    Caption = 'Bid Opening Date (Technical)';
                }
                field("Late Bid (Opening Stage)"; "Late Bid (Opening Stage)")
                {
                }
                field("Withdrawn Bid (Opening Stage)"; "Withdrawn Bid (Opening Stage)")
                {
                }
                field("Weighted Tech Score %"; "Weighted Tech Score %")
                {
                }
                field("Read-out Bid Price (A)"; "Read-out Bid Price (A)")
                {
                }
                field("Arithmetic Corrections (B)"; "Arithmetic Corrections (B)")
                {
                }
                field("Corrected Bid Price (C=A+B)"; "Corrected Bid Price (C=A+B)")
                {
                }
                field("Unconditional Discount % (D)"; "Unconditional Discount % (D)")
                {
                }
                field("Unconditional Disc Amount (E)"; "Unconditional Disc Amount (E)")
                {
                }
                field("Corrected & Disc Bid Price"; "Corrected & Disc Bid Price")
                {
                }
                field("Any Additional Adjustments (G)"; "Any Additional Adjustments (G)")
                {
                }
                field("Any Priced Deviations (H))"; "Any Priced Deviations (H))")
                {
                }
                field("Final Evaluated Bid Price"; "Final Evaluated Bid Price")
                {
                }
                field("Final Tender Outcome"; "Final Tender Outcome")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(38), "No." = field("No."), "Document Type" = field("Document Type");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
            part(Control13; "Pending Approval FactBox")
            {
                SubPageLink = "Table ID" = const(38), "Document Type" = field("Document Type"), "Document No." = field("No.");
                ApplicationArea = Suite;
                Visible = OpenApprovalEntriesExistForCurrUser;
            }
            part(Control1901138007; "Vendor Details FactBox")
            {
                SubPageLink = "No." = field("Buy-from Vendor No.");
                ApplicationArea = Suite;
                Visible = false;
            }
            part(Control1904651607; "Vendor Statistics FactBox")
            {
                SubPageLink = "No." = field("Pay-to Vendor No.");
                ApplicationArea = Suite;
            }
            part(Control1903435607; "Vendor Hist. Buy-from FactBox")
            {
                SubPageLink = "No." = field("Buy-from Vendor No.");
                ApplicationArea = Suite;
            }
            part(Control1906949207; "Vendor Hist. Pay-to FactBox")
            {
                SubPageLink = "No." = field("Pay-to Vendor No.");
                ApplicationArea = Suite;
                Visible = false;
            }
            part(Control5; "Purchase Line FactBox")
            {
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No."), "Line No." = field("Line No.");
                Provider = PurchLines;
                ApplicationArea = Suite;
            }
            part(ApprovalFactBox; "Approval FactBox")
            {
                ApplicationArea = Suite;
                Visible = false;
            }
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
                ApplicationArea = Suite;
                Visible = false;
                ShowFilter = false;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                ApplicationArea = Suite;
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action59)
            {
                Caption = '&Quote';
                Image = Quote;
                action(AttachDocuments)
                {
                    Caption = 'Attach Document';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        DMSManagement.UploadDocument(DMSDocuments."Document Type"::"Imprest Memo","No.",'Imprest Memo',RECORDID);
                    end;
                }
                action(Statistics)
                {
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    begin
                        CalcInvDiscForHeader;
                        COMMIT;
                        PAGE.RUNMODAL(PAGE::"Purchase Statistics",Rec);
                        PurchCalcDiscByType.ResetRecalculateInvoiceDisc(Rec);
                    end;
                }
                action(Action62)
                {
                    RunObject = page "Vendor Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Vendor';
                    ToolTip = 'View or edit detailed information about the vendor on the purchase document.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("Buy-from Vendor No.");
                    Promoted = true;
                    Enabled = "Buy-from Vendor No." <> '';
                    Image = Vendor;
                    PromotedCategory = Category9;
                }
                action(Action63)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category7;
                }
                action(Action111)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "No." <> '';
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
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
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        WorkflowsEntriesBuffer: Record "Workflows Entries Buffer";
                    begin
                        ApprovalsMgmtOpen.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category7;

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
                action("Owners/Directors")
                {
                    RunObject = page "Bid Business Owner";
                    RunPageLink = No = field("No.");
                    Promoted = true;
                    Image = Absence;
                    PromotedCategory = Category7;
                }
                action("Preference & Reservation")
                {
                    RunObject = page "Bid Preference & Reservation";
                    RunPageLink = "Document No." = field("No.");
                    Promoted = true;
                    Image = Reserve;
                    PromotedCategory = Category8;
                }
                action("Litigation History")
                {
                    RunObject = page "Bid Litigation History";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = History;
                    PromotedCategory = Category7;
                }
                action(Action22)
                {
                    RunObject = page "Bid Vendor Bank Account";
                    Caption = 'Bank Accounts';
                    ToolTip = 'View or set up the vendor''s bank accounts. You can set up any number of bank accounts for each vendor.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = BankAccount;
                    PromotedCategory = Category7;
                }
                action("Past Experience")
                {
                    RunObject = page "Bid Past Experience";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Relationship;
                    PromotedCategory = Category7;
                }
                action("Audited Balance Sheet")
                {
                    RunObject = page "Bid Audited Balance Sheet";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Balance;
                    PromotedCategory = Category7;
                }
                action("Audited Income Statement")
                {
                    RunObject = page "Bid Audited Income Statement";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = GLAccountBalance;
                    PromotedCategory = Category7;
                }
                action("Tender Security")
                {
                    RunObject = page "Bid_Contract Security Register";
                    RunPageLink = "No." = field("No."), "IFS No" = field("Invitation For Supply No"), "Vendor No." = field("Vendor No.");
                    Promoted = true;
                    Image = SocialSecurity;
                    PromotedCategory = Category7;
                }
                action("Proposed Personnel Specification")
                {
                    RunObject = page "Bid Key Staff";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = SalesPerson;
                    PromotedCategory = Category4;
                }
                action("Personnel Compliance Checklist")
                {
                    RunObject = page "Bid Personnel Compliance";
                    RunPageLink = "Document No." = field("No.");
                    Promoted = true;
                    Image = CheckList;
                    PromotedCategory = Category4;
                }
                action("Proposed Equipment Specification")
                {
                    RunObject = page "Bid Equipment Specification";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = MachineCenterLoad;
                    PromotedCategory = Category4;
                }
                action("Equipment Compliance Checklist")
                {
                    RunObject = page "Bid Equipment Compliance";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = CheckList;
                    PromotedCategory = Category4;
                }
                action("Filed Bid Response Documents")
                {
                    RunObject = page "Bid Filed Document";
                    RunPageLink = "No." = field("No."), "Vendor No" = field("Vendor No.");
                    Promoted = true;
                    Image = Filed;
                    PromotedCategory = Category4;
                }
            }
        }
        area(Processing)
        {
            group(Action23)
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
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ToolTip = 'Reject to approve the incoming document. Note that this is not related to approval workflows.';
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
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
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
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action92)
            {
                Caption = 'Print';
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
                    var
                        LinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
                    begin
                        IF ApplicationAreaMgmtFacade.IsFoundationEnabled THEN
                          LinesInstructionMgt.PurchaseCheckAllLinesHaveQuantityAssigned(Rec);

                        DocPrint.PrintPurchHeader(Rec);
                    end;
                }
                action(Send)
                {
                    Ellipsis = true;
                    Caption = 'Send';
                    ToolTip = 'Prepare to send the document according to the vendor''s sending profile, such as attached to an email. The Send document to window opens first so you can confirm or select a sending profile.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = SendToMultiple;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    var
                        PurchaseHeader: Record "Purchase Header";
                    begin
                        PurchaseHeader := Rec;
                        CurrPage.SETSELECTIONFILTER(PurchaseHeader);
                        PurchaseHeader.SendRecords;
                    end;
                }
            }
            group(Action3)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                separator(Action148)
                {
                }
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    ToolTip = 'Release the document to the next stage of processing. When a document is released, it will be included in all availability calculations from the expected receipt date of the items. You must reopen the document before you can make changes to it.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = Status <> Status::Open;
                    Image = ReOpen;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
            }
            group(Action64)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CalculateInvoiceDiscount)
                {
                    AccessByPermission = tabledata "Vendor Invoice Disc." = R;
                    Caption = 'Calculate &Invoice Discount';
                    ToolTip = 'Calculate the invoice discount for the purchase quote.';
                    ApplicationArea = Suite;
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    begin
                        ApproveCalcInvDisc;
                        PurchCalcDiscByType.ResetRecalculateInvoiceDisc(Rec);
                    end;
                }
                separator(Action144)
                {
                }
                action(Action143)
                {
                    Ellipsis = true;
                    Caption = 'Get St&d. Vend. Purchase Codes';
                    ToolTip = 'View a list of the standard purchase lines that have been assigned to the vendor to be used for recurring purchases.';
                    ApplicationArea = Suite;
                    Image = VendorCode;

                    trigger OnAction()
                    var
                        StdVendPurchCode: Record "Standard Vendor Purchase Code";
                    begin
                        StdVendPurchCode.InsertPurchLines(Rec);
                    end;
                }
                separator(Action146)
                {
                }
                action(CopyDocument)
                {
                    Ellipsis = true;
                    Caption = 'Copy Document';
                    ToolTip = 'Copy document lines and header information from another sales document to this document. You can copy a posted sales invoice into a new sales invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = CopyDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;
                    end;
                }
                action("Archive Document")
                {
                    Caption = 'Archi&ve Document';
                    ToolTip = 'Send the document to the archive, for example because it is too soon to delete it. Later, you delete or reprocess the archived document.';
                    ApplicationArea = Suite;
                    Image = Archive;

                    trigger OnAction()
                    begin
                        ArchiveManagement.ArchivePurchDocument(Rec);
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                group(IncomingDocument)
                {
                    Caption = 'Incoming Document';
                    // TODO: C/AL property not converted: ActionContainerType=NewDocumentItems
                    Image = Documents;
                    action(IncomingDocCard)
                    {
                        Caption = 'View Incoming Document';
                        ToolTip = 'View any incoming document records and file attachments that exist for the entry or document, for example for auditing purposes';
                        ApplicationArea = Suite;
                        Enabled = HasIncomingDocument;
                        Image = ViewOrder;

                        trigger OnAction()
                        var
                            IncomingDocument: Record "Incoming Document";
                        begin
                            IncomingDocument.ShowCardFromEntryNo("Incoming Document Entry No.");
                        end;
                    }
                    action(SelectIncomingDoc)
                    {
                        AccessByPermission = tabledata "Incoming Document" = R;
                        Caption = 'Select Incoming Document';
                        ToolTip = 'Select an incoming document record and file attachment that you want to link to the entry or document.';
                        ApplicationArea = Suite;
                        Image = SelectLineToApply;

                        trigger OnAction()
                        var
                            IncomingDocument: Record "Incoming Document";
                        begin
                            VALIDATE("Incoming Document Entry No.",IncomingDocument.SelectIncomingDocument("Incoming Document Entry No.",RECORDID));
                        end;
                    }
                    action(IncomingDocAttachFile)
                    {
                        Ellipsis = true;
                        Caption = 'Create Incoming Document from File';
                        ToolTip = 'Create an incoming document from a file that you select from the disk. The file will be attached to the incoming document record.';
                        ApplicationArea = Suite;
                        Enabled = ("Incoming Document Entry No." = 0) AND ("No." <> '');
                        Image = Attach;

                        trigger OnAction()
                        var
                            IncomingDocumentAttachment: Record "Incoming Document Attachment";
                        begin
                            IncomingDocumentAttachment.NewAttachmentFromPurchaseDocument(Rec);
                        end;
                    }
                    action(RemoveIncomingDoc)
                    {
                        Caption = 'Remove Incoming Document';
                        ToolTip = 'Remove any incoming document records and file attachments.';
                        ApplicationArea = Suite;
                        Enabled = HasIncomingDocument;
                        Image = RemoveLine;

                        trigger OnAction()
                        var
                            IncomingDocument: Record "Incoming Document";
                        begin
                            IF IncomingDocument.GET("Incoming Document Entry No.") THEN
                              IncomingDocument.RemoveLinkToRelatedRecord;
                            "Incoming Document Entry No." := 0;
                            MODIFY(TRUE);
                        end;
                    }
                }
            }
            group(Action39)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF  ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                    end;
                }
            }
            group(Action7)
            {
                Caption = 'Make Order';
                Image = MakeOrder;
                action(MakeOrder)
                {
                    Caption = 'Make &Order';
                    ToolTip = 'Convert the purchase quote to a purchase order.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = MakeOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.PrePostApprovalCheckPurch(Rec) THEN
                          CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order (Yes/No)",Rec);
                    end;
                }
            }
        }
    }

    var
        ApprovalsMgmtOpen: Codeunit "Approvals Mgmt.";
        CopyPurchDoc: Report "Copy Purchase Document";
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
        ArchiveManagement: Codeunit ArchiveManagement;
        PurchCalcDiscByType: Codeunit "Purch - Calc Disc. By Type";
        FormatAddress: Codeunit "Format Address";
        ChangeExchangeRate: Page "Change Exchange Rate";
        ShipToOptions: Option "Default (Company Address)",Location,"Custom Address";
        PayToOptions: Option "Default (Vendor)","Another Vendor";
        HasIncomingDocument: Boolean;
        DocNoVisible: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        ShowShippingOptionsWithLocation: Boolean;
        IsBuyFromCountyVisible: Boolean;
        IsPayToCountyVisible: Boolean;
        IsShipToCountyVisible: Boolean;
        DMSDocuments: Record "DMS Documents";
        DMSManagement: Codeunit "DMS Management";

    local procedure ActivateFields()
    begin
        IsBuyFromCountyVisible := FormatAddress.UseCounty("Buy-from Country/Region Code");
        IsPayToCountyVisible := FormatAddress.UseCounty("Pay-to Country/Region Code");
        IsShipToCountyVisible := FormatAddress.UseCounty("Ship-to Country/Region Code");
    end;

    local procedure ApproveCalcInvDisc()
    begin
        CurrPage.PurchLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure SaveInvoiceDiscountAmount()
    var
        DocumentTotals: Codeunit "Document Totals";
    begin
        CurrPage.SAVERECORD;
        DocumentTotals.PurchaseRedistributeInvoiceDiscountAmountsOnDocument(Rec);
        CurrPage.UPDATE(FALSE);
    end;

    local procedure PurchaserCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        CurrPage.UPDATE;
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        CurrPage.UPDATE;
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        CurrPage.UPDATE;
    end;

    local procedure SetDocNoVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Reminder,FinChMemo;
    begin
        DocNoVisible := DocumentNoVisibility.PurchaseDocumentNoIsVisible(DocType::Quote,"No.");
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
        HasIncomingDocument := "Incoming Document Entry No." <> 0;
    end;

    local procedure ValidateShippingOption()
    begin
        CASE ShipToOptions OF
          ShipToOptions::"Default (Company Address)",
          ShipToOptions::"Custom Address":
            VALIDATE("Location Code",'');
          ShipToOptions::Location:
            VALIDATE("Location Code");
        END;
    end;

    local procedure CalculateCurrentShippingAndPayToOption()
    begin
        IF "Location Code" <> '' THEN
          ShipToOptions := ShipToOptions::Location
        ELSE
          IF ShipToAddressEqualsCompanyShipToAddress THEN
            ShipToOptions := ShipToOptions::"Default (Company Address)"
          ELSE
            ShipToOptions := ShipToOptions::"Custom Address";

        IF "Pay-to Vendor No." = "Buy-from Vendor No." THEN
          PayToOptions := PayToOptions::"Default (Vendor)"
        ELSE
          PayToOptions := PayToOptions::"Another Vendor";
    end;

    trigger OnInit()
    begin
        ShowShippingOptionsWithLocation := ApplicationAreaMgmtFacade.IsLocationEnabled OR ApplicationAreaMgmtFacade.IsAllDisabled;
    end;

    trigger OnOpenPage()
    begin
        IF UserMgt.GetPurchasesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetPurchasesFilter);
          FILTERGROUP(0);
        END;

        ActivateFields;

        SetDocNoVisible;
    end;

    trigger OnAfterGetRecord()
    begin
        CalculateCurrentShippingAndPayToOption;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetPurchasesFilter;

        IF (NOT DocNoVisible) AND ("No." = '') THEN
          SetBuyFromVendorFromFilter;

        CalculateCurrentShippingAndPayToOption;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(ConfirmDeletion);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CurrPage.ApprovalFactBox.PAGE.UpdateApprovalEntriesFromSourceRecord(RECORDID);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    end;
}
