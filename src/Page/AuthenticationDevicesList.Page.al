page 56014 "Authentication Devices  List"
{
    Editable = false;
    Caption = 'Authentication Devices  List';
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const("Order"));
    DataCaptionFields = "Sell-to Customer No.";
    PageType = List;
    CardPageId = "Authentication Devices Card";
    PromotedActionCategories = 'New,Process,Report,Request Approval,Order';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the sales document.';
                    ApplicationArea = Basic, Suite;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the number of the customer who will receive the products and be billed by default.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the name of the customer who will receive the products and be billed by default.';
                    ApplicationArea = Basic, Suite;
                }
                field("External Document No."; "External Document No.")
                {
                    ToolTip = 'Specifies the number that the customer uses in their own system to refer to this sales document.';
                    ApplicationArea = Basic, Suite;
                }
                field("Sell-to Post Code"; "Sell-to Post Code")
                {
                    ToolTip = 'Specifies the postal code of the address.';
                    Visible = false;
                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region code of the address.';
                    Visible = false;
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    ToolTip = 'Specifies the name of the person to contact at the customer.';
                    Visible = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the customer to whom you will send the sales invoice when this customer is different from the sell-to customer.';
                    Visible = false;
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ToolTip = 'Specifies the customer to whom you will send the sales invoice, when different from the customer that you are selling to.';
                    Visible = false;
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ToolTip = 'Specifies the postal code of the address.';
                    Visible = false;
                }
                field("Bill-to Country/Region Code"; "Bill-to Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region code of the address.';
                    Visible = false;
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                    ToolTip = 'Specifies the name of the person you should contact at the customer who you are sending the invoice to.';
                    Visible = false;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ToolTip = 'Specifies the code for another shipment address than the customer''s own address, which is entered by default.';
                    Visible = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ToolTip = 'Specifies the name that products on the sales document will be shipped to.';
                    Visible = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ToolTip = 'Specifies the postal code of the address.';
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region code of the address.';
                    Visible = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ToolTip = 'Specifies the name of the contact person at the address that products will be shipped to.';
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ToolTip = 'Specifies the date when the posting of the sales document will be recorded.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for Shortcut Dimension 1.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for Shortcut Dimension 2.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location from where inventory items to the customer on the sales document are to be shipped by default.';
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies the name of the salesperson who is assigned to the customer.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    ToolTip = 'Specifies the ID of the user who is responsible for the document.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency of amounts on the sales document.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Document Date"; "Document Date")
                {
                    ToolTip = 'Specifies the date on which you created the sales document.';
                    ApplicationArea = Basic, Suite;
                }
                field("Requested Delivery Date"; "Requested Delivery Date")
                {
                    ToolTip = 'Specifies the date that the customer has asked for the order to be delivered.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Campaign No."; "Campaign No.")
                {
                    ToolTip = 'Specifies the campaign number the document is linked to.';
                    Visible = false;
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies whether the document is open, waiting to be approved, has been invoiced for prepayment, or has been released to the next stage of processing.';
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Due Date"; "Due Date")
                {
                    ToolTip = 'Specifies when the sales invoice must be paid.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ToolTip = 'Specifies the payment discount percentage that is granted if the customer pays on or before the date entered in the Pmt. Discount Date field. The discount percentage is specified in the Payment Terms Code field.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ToolTip = 'Specifies how items on the sales document are shipped to the customer.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ToolTip = 'Specifies which shipping agent is used to transport the items on the sales document to the customer.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies which shipping agent service is used to transport the items on the sales document to the customer.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Package Tracking No."; "Package Tracking No.")
                {
                    ToolTip = 'Specifies the shipping agent''s package number.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ToolTip = 'Specifies the date you expect to ship items on the sales document.';
                    Visible = false;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    ToolTip = 'Specifies if the customer accepts partial shipment of orders.';
                    Visible = false;
                }
                field("Completely Shipped"; "Completely Shipped")
                {
                    ToolTip = 'Specifies whether all the items on the order have been shipped or, in the case of inbound items, completely received.';
                    ApplicationArea = Basic, Suite;
                }
                field("Job Queue Status"; "Job Queue Status")
                {
                    ToolTip = 'Specifies the status of a job queue entry or task that handles the posting of sales orders.';
                    ApplicationArea = All;
                    Visible = JobQueueActive;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1902018507; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No."), "Date Filter" = field("Date Filter");
                ApplicationArea = Basic, Suite;
            }
            part(Control1900316107; "Customer Details FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No."), "Date Filter" = field("Date Filter");
                ApplicationArea = Basic, Suite;
            }
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
                ShowFilter = false;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102601000)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action1102601013)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edits dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                    end;
                }
                action(Statistics)
                {
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Sales Order Statistics",Rec);
                    end;
                }
                action(Approvals)
                {
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Sales Header",Enum::"Approval Document Type".FromInteger("Document Type".AsInteger()),"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action1102601008)
                {
                    RunObject = page "Sales Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
            }
            group(Action9)
            {
                Caption = 'Documents';
                Image = Documents;
                action(Action1102601009)
                {
                    RunObject = page "Posted Sales Shipments";
                    Caption = 'S&hipments';
                    ToolTip = 'View the history of posted sales shipments that have been posted for the document.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Image = Shipment;
                }
                action(PostedSalesInvoices)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Invoices';
                    ToolTip = 'View the history of posted sales invoices that have been posted for the document.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Image = Invoice;
                }
                action(PostedSalesPrepmtInvoices)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Prepa&yment Invoices';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentInvoice;
                }
                action(Action1102601012)
                {
                    RunObject = page "Posted Sales Credit Memos";
                    Caption = 'Prepayment Credi&t Memos';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentCreditMemo;
                }
            }
            group(Action10)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action1102601016)
                {
                    RunObject = page "Whse. Shipment Lines";
                    Caption = 'Whse. Shipment Lines';
                    RunPageView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                    RunPageLink = "Source Type" = const(37), "Source Subtype" = field("Document Type"), "Source No." = field("No.");
                    Image = ShipmentLines;
                }
                action(Action1102601017)
                {
                    RunObject = page "Warehouse Activity List";
                    Caption = 'In&vt. Put-away/Pick Lines';
                    RunPageView = sorting("Source Document", "Source No.", "Location Code");
                    RunPageLink = "Source Document" = const("Sales Order"), "Source No." = field("No.");
                    Image = PickLines;
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics CRM';
                Visible = CRMIntegrationEnabled;
                action(CRMGoToSalesOrderListInNAV)
                {
                    Caption = 'Sales Order List';
                    ToolTip = 'Open the Dynamics CRM Sales Order List page in Dynamics NAV';
                    ApplicationArea = Basic, Suite;
                    Visible = CRMIntegrationEnabled;
                    Enabled = CRMIntegrationEnabled;
                    Image = Order;

                    trigger OnAction()
                    var
                        CRMSalesorder: Record "CRM Salesorder";
                    begin
                        PAGE.RUN(PAGE::"CRM Sales Order List",CRMSalesorder);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action12)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Promoted = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed.';
                    Promoted = true;
                    Image = ReOpen;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualReopen(Rec);
                    end;
                }
            }
            group(Action1102601001)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action102)
                {
                    Caption = 'Pla&nning';
                    Image = Planning;

                    trigger OnAction()
                    var
                        SalesOrderPlanningForm: Page "Sales Order Planning";
                    begin
                        SalesOrderPlanningForm.SetSalesOrder("No.");
                        SalesOrderPlanningForm.RUNMODAL;
                    end;
                }
                action(Action1102601020)
                {
                    AccessByPermission = tabledata "Order Promising Line" = R;
                    Caption = 'Order &Promising';
                    Image = OrderPromising;

                    trigger OnAction()
                    var
                        OrderPromisingLine: Record "Order Promising Line" temporary;
                    begin
                        OrderPromisingLine.SETRANGE("Source Type","Document Type");
                        OrderPromisingLine.SETRANGE("Source ID","No.");
                        PAGE.RUNMODAL(PAGE::"Order Promising Lines",OrderPromisingLine);
                    end;
                }
                action(Action1102601053)
                {
                    AccessByPermission = tabledata "IC G/L Account" = R;
                    Caption = 'Send IC Sales Order Cnfmn.';
                    Image = IntercompanyOrder;

                    trigger OnAction()
                    var
                        ICInOutboxMgt: Codeunit ICInboxOutboxMgt;
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN
                          ICInOutboxMgt.SendSalesDoc(Rec,FALSE);
                    end;
                }
            }
            group(Action24)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Send an approval request.';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckSalesApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendSalesDocForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord;
                    PromotedIsBig = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelSalesApprovalRequest(Rec);
                    end;
                }
            }
            group(Action3)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action100)
                {
                    AccessByPermission = tabledata "Posted Invt. Pick Header" = R;
                    Ellipsis = true;
                    Caption = 'Create Inventor&y Put-away/Pick';
                    Image = CreatePutawayPick;

                    trigger OnAction()
                    begin
                        CreateInvtPutAwayPick;

                        IF NOT FIND('=><') THEN
                          INIT;
                    end;
                }
                action(Action1102601043)
                {
                    AccessByPermission = tabledata "Warehouse Shipment Header" = R;
                    Caption = 'Create &Whse. Shipment';
                    Image = NewShipment;

                    trigger OnAction()
                    var
                        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
                    begin
                        GetSourceDocOutbound.CreateFromSalesOrder(Rec);

                        IF NOT FIND('=><') THEN
                          INIT;
                    end;
                }
            }
            group(Action49)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Ellipsis = true;
                    Caption = 'P&ost';
                    ToolTip = 'Finalize the document or journal by posting the amounts and quantities to the related accounts in your company books.';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post (Yes/No)");
                    end;
                }
                action(PostAndSend)
                {
                    Ellipsis = true;
                    Caption = 'Post and Send';
                    ToolTip = 'Finalize and prepare to send the document according to the customer''s sending profile, such as attached to an email. The Send document to window opens where you can confirm or select a sending profile.';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostMail;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post and Send");
                    end;
                }
                action(Action1102601002)
                {
                    Ellipsis = true;
                    Caption = 'Test Report';
                    ToolTip = 'View a test report so that you can find and correct any errors before you perform the actual posting of the journal or document.';
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint.PrintSalesHeader(Rec);
                    end;
                }
                action(Action50)
                {
                    Ellipsis = true;
                    Caption = 'Post &Batch';
                    Promoted = true;
                    Image = PostBatch;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        REPORT.RUNMODAL(REPORT::"Batch Post Sales Orders",TRUE,TRUE,Rec);
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                action(Action8)
                {
                    Caption = 'Remove From Job Queue';
                    ToolTip = 'Remove the scheduled processing of this record from the job queue.';
                    ApplicationArea = All;
                    Visible = JobQueueActive;
                    Image = RemoveLine;

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
                action(Action22)
                {
                    Caption = 'Preview Posting';
                    ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';
                    Image = ViewPostedOrder;

                    trigger OnAction()
                    begin
                        ShowPreview
                    end;
                }
            }
            group(Action150)
            {
                Caption = '&Print';
                Image = Print;
                action(Action152)
                {
                    Ellipsis = true;
                    Caption = 'Work Order';
                    Image = Print;

                    trigger OnAction()
                    begin
                        DocPrint.PrintSalesOrder(Rec,Usage::"Work Order");
                    end;
                }
                action(Action7)
                {
                    Caption = 'Pick Instruction';
                    Image = Print;

                    trigger OnAction()
                    begin
                        DocPrint.PrintSalesOrder(Rec,Usage::"Pick Instruction");
                    end;
                }
            }
            group(Action19)
            {
                Caption = '&Order Confirmation';
                Image = Email;
                action(Action18)
                {
                    Ellipsis = true;
                    Caption = 'Email Confirmation';
                    ToolTip = 'Send an order confirmation by email. The Send Email window opens prefilled for the customer so you can add or change information before you send the email.';
                    Image = Email;

                    trigger OnAction()
                    begin
                        DocPrint.EmailSalesHeader(Rec);
                    end;
                }
                action(Action151)
                {
                    Ellipsis = true;
                    Caption = 'Print Confirmation';
                    ToolTip = 'Print an order confirmation. A report request window opens where you can specify what to include on the print-out.';
                    Promoted = true;
                    Visible = NOT IsOfficeAddin;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        DocPrint.PrintSalesOrder(Rec,Usage::"Order Confirmation");
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Action1904702706)
            {
                RunObject = report "Sales Reservation Avail.";
                Caption = 'Sales Reservation Avail.';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
        }
    }

    var
        ApplicationAreaMgmtFacadeBC29: Codeunit "Application Area Mgmt. Facade";
        ApplicationAreaSetup: Record "Application Area Setup";
        DocPrint: Codeunit "Document-Print";
        ReportPrint: Codeunit "Test Report-Print";
        UserMgt: Codeunit "User Setup Management";
        Usage: Option "Order Confirmation","Work Order","Pick Instruction";
        JobQueueActive: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CRMIntegrationEnabled: Boolean;
        IsOfficeAddin: Boolean;
        CanCancelApprovalForRecord: Boolean;
        SkipLinesWithoutVAT: Boolean;

    procedure ShowPreview()
    var
        SalesPostYesNo: Codeunit "Sales-Post (Yes/No)";
    begin
        SalesPostYesNo.Preview(Rec);
    end;

    local procedure SetControlVisibility()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
    end;

    local procedure Post(PostingCodeunitID: Integer)
    var
        LinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
    begin
        IF ApplicationAreaMgmtFacadeBC29.IsFoundationEnabled THEN
          LinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);

        SendToPosting(PostingCodeunitID);

        CurrPage.UPDATE(FALSE);
    end;

    procedure SkipShowingLinesWithoutVAT()
    begin
        SkipLinesWithoutVAT := TRUE;
    end;

    local procedure ShowHeader(): Boolean
    var
        CashFlowManagement: Codeunit "Cash Flow Management";
    begin
        IF SkipLinesWithoutVAT AND (CashFlowManagement.GetTaxAmountFromSalesOrder(Rec) = 0) THEN
          EXIT(FALSE);

        EXIT(TRUE);
    end;

    trigger OnOpenPage()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        OfficeMgt: Codeunit "Office Management";
    begin
        IF UserMgt.GetSalesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetSalesFilter);
          FILTERGROUP(0);
        END;

        SETRANGE("Date Filter",0D,WORKDATE - 1);

        JobQueueActive := SalesSetup.JobQueueActive;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        IsOfficeAddin := OfficeMgt.IsAvailable;

        CopySellToCustomerFilter;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        EXIT(FIND(Which) AND ShowHeader);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        NewStepCount: Integer;
    begin
        REPEAT
          NewStepCount := NEXT(Steps);
        UNTIL (NewStepCount = 0) OR ShowHeader;

        EXIT(NewStepCount);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetControlVisibility;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
    end;
}
