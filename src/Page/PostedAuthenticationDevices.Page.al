page 56016 "Posted Authentication Devices"
{
    Editable = false;
    Caption = 'Posted Sales Invoices';
    SourceTable = "Sales Invoice Header";
    SourceTableView = sorting("Posting Date") order(descending);
    PageType = List;
    CardPageId = "Posted Authentication Sales";
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Invoice,Navigate,Correct';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the posted invoice number.';
                    ApplicationArea = Basic, Suite;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the number of the customer the invoice concerns.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    Caption = 'Customer';
                    ToolTip = 'Specifies the name of the customer that you shipped the items on the invoice to.';
                    ApplicationArea = Basic, Suite;
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency code of the invoice.';
                }
                field("Due Date"; "Due Date")
                {
                    ToolTip = 'Specifies the date on which the invoice is due for payment.';
                    ApplicationArea = Basic, Suite;
                }
                field(Amount; Amount)
                {
                    ToolTip = 'Specifies the total, in the currency of the invoice, of the amounts on all the invoice lines. The amount does not include VAT.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        SETRANGE("No.");
                        PAGE.RUNMODAL(PAGE::"Posted Sales Invoice",Rec)
                    end;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ToolTip = 'Specifies the total of the amounts in all the amount fields on the invoice, in the currency of the invoice. The amount includes VAT.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        SETRANGE("No.");
                        PAGE.RUNMODAL(PAGE::"Posted Sales Invoice",Rec)
                    end;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    ToolTip = 'Specifies the amount that remains to be paid for the posted sales invoice.';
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
                    ToolTip = 'Specifies the name of the person to contact when you communicate with the customer that you shipped the items to.';
                    Visible = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the number of the customer the invoice was sent to.';
                    Visible = false;
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ToolTip = 'Specifies the name of the customer that the invoice was sent to.';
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
                    ToolTip = 'Specifies the name of the person you regularly contact when you communicate with the customer to whom the invoice was sent.';
                    Visible = false;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ToolTip = 'This field is used with shipments to customers with multiple ship-to addresses.';
                    Visible = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ToolTip = 'Specifies the name of the customer that the items were shipped to.';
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
                    ToolTip = 'Specifies the name of the person you regularly contact at the customer to whom the items were shipped.';
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ToolTip = 'Specifies the date when the invoice was posted.';
                    Visible = false;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies which salesperson is associated with the invoice.';
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the invoice.';
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the invoice.';
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the code for the location from which the items were shipped.';
                }
                field("No. Printed"; "No. Printed")
                {
                    ToolTip = 'Specifies how many times the invoice has been printed.';
                    ApplicationArea = Basic, Suite;
                }
                field("Document Date"; "Document Date")
                {
                    ToolTip = 'Specifies the date when you created the sales document.';
                    Visible = false;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the purchase document.';
                    Visible = false;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ToolTip = 'Specifies the payment discount percentage granted if payment is made by the date entered in the Pmt. Discount Date field.';
                    Visible = false;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ToolTip = 'Specifies the code that represents the shipment method for the invoice.';
                    Visible = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ToolTip = 'Specifies which shipping agent is used to transport the items on the sales document to the customer.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field(Closed; Closed)
                {
                    ToolTip = 'Specifies if the posted sales invoice is paid. The check box will also be selected if a credit memo for the remaining amount has been applied.';
                    ApplicationArea = Basic, Suite;
                }
                field(Cancelled; Cancelled)
                {
                    ToolTip = 'Specifies if the posted sales invoice has been either corrected or canceled.';
                    ApplicationArea = Basic, Suite;
                    HideValue = NOT Cancelled;
                    Style = Unfavorable;
                    StyleExpr = Cancelled;

                    trigger OnDrillDown()
                    begin
                        ShowCorrectiveCreditMemo;
                    end;
                }
                field(Corrective; Corrective)
                {
                    ToolTip = 'Specifies if the posted sales invoice is a corrective document.';
                    ApplicationArea = Basic, Suite;
                    HideValue = NOT Corrective;
                    Style = Unfavorable;
                    StyleExpr = Corrective;

                    trigger OnDrillDown()
                    begin
                        ShowCancelledCreditMemo;
                    end;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ToolTip = 'Copies the date for this field from the Shipment Date field on the sales header, which is used for planning purposes.';
                    Visible = false;
                }
                field("Document Exchange Status"; "Document Exchange Status")
                {
                    ToolTip = 'Specifies the status of the document if you are using a document exchange service to send it as an electronic document. The status values are reported by the document exchange service.';
                    ApplicationArea = Basic, Suite;
                    Visible = DocExchStatusVisible;
                    StyleExpr = DocExchStatusStyle;

                    trigger OnDrillDown()
                    begin
                        //DocExchStatusDrillDown;
                    end;
                }
                field("<Document Exchange Status>"; "Coupled to CRM")
                {
                    ToolTip = 'Specifies that the posted sales order is coupled to a sales order in Microsoft CRM.';
                    ApplicationArea = All;
                    Visible = CRMIntegrationEnabled;
                }
            }
        }
        area(FactBoxes)
        {
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
                Visible = NOT IsOfficeAddin;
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
            group(Action19)
            {
                Caption = '&Invoice';
                Image = Invoice;
                action(Statistics)
                {
                    RunObject = page "Sales Invoice Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category4;
                }
                action(Action32)
                {
                    RunObject = page "Sales Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = const("Posted Invoice"), "No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                }
                action(Action1102601000)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action(IncomingDoc)
                {
                    AccessByPermission = tabledata "Incoming Document" = R;
                    Caption = 'Incoming Document';
                    Promoted = true;
                    Image = Document;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        IncomingDocument: Record "Incoming Document";
                    begin
                        IncomingDocument.ShowCard("No.","Posting Date");
                    end;
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics CRM';
                Visible = CRMIntegrationEnabled;
                action(CRMGotoInvoice)
                {
                    Caption = 'Invoice';
                    ToolTip = 'Open the coupled Microsoft Dynamics CRM account.';
                    ApplicationArea = All;
                    Enabled = CRMIsCoupledToRecord;
                    Image = CoupledSalesInvoice;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(RECORDID);
                    end;
                }
                action(CreateInCRM)
                {
                    Caption = 'Create Invoice in Dynamics CRM';
                    ToolTip = 'Generate the document in the coupled Microsoft Dynamics CRM account.';
                    ApplicationArea = All;
                    Enabled = NOT CRMIsCoupledToRecord;
                    Image = NewSalesInvoice;

                    trigger OnAction()
                    var
                        SalesInvoiceHeader: Record "Sales Invoice Header";
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        SalesInvoiceHeaderRecordRef: RecordRef;
                    begin
                        CurrPage.SETSELECTIONFILTER(SalesInvoiceHeader);
                        SalesInvoiceHeader.NEXT;

                        IF SalesInvoiceHeader.COUNT = 1 THEN
                          CRMIntegrationManagement.CreateNewRecordInCRM(RECORDID,FALSE)
                        ELSE BEGIN
                          SalesInvoiceHeaderRecordRef.GETTABLE(SalesInvoiceHeader);
                          CRMIntegrationManagement.CreateNewRecordsInCRM(SalesInvoiceHeaderRecordRef);
                        END;
                    end;
                }
            }
        }
        area(Processing)
        {
            action(SendCustom)
            {
                Ellipsis = true;
                Caption = 'Send';
                ToolTip = 'Prepare to send the document according to the customer''s sending profile, such as attached to an email. The Send document to window opens where you can confirm or select a sending profile.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = SendToMultiple;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SETSELECTIONFILTER(SalesInvHeader);
                    SalesInvHeader.SendRecords;
                end;
            }
            action(Print)
            {
                Ellipsis = true;
                Caption = '&Print';
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SETSELECTIONFILTER(SalesInvHeader);
                    SalesInvHeader.PrintRecords(TRUE);
                end;
            }
            action(Email)
            {
                Caption = 'Send by &Email';
                ToolTip = 'Prepare to send the document by email. The Send Email window opens prefilled for the customer where you can add or change information before you send the email.';
                ApplicationArea = Basic, Suite;
                Image = Email;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SETSELECTIONFILTER(SalesInvHeader);
                    SalesInvHeader.EmailRecords(TRUE);
                end;
            }
            action(Navigate)
            {
                Caption = '&Navigate';
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
                Image = Navigate;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    Navigate;
                end;
            }
            action(ActivityLog)
            {
                Caption = 'Activity Log';
                ToolTip = 'View the status and any errors if the document was sent as an electronic document or OCR file through the document exchange service.';
                ApplicationArea = Basic, Suite;
                Image = Log;

                trigger OnAction()
                var
                    ActivityLog: Record "Activity Log";
                begin
                    ActivityLog.ShowEntries(RECORDID);
                end;
            }
            group(Action38)
            {
                Caption = 'Correct';
                action(CorrectInvoice)
                {
                    Caption = 'Correct';
                    ToolTip = 'Reverse this posted invoice and automatically create a new invoice with the same information that you can correct before posting. This posted invoice will automatically be canceled.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Undo;
                    PromotedCategory = Category6;
                    PromotedOnly = true;
                    Scope = Repeater;

                    trigger OnAction()
                    begin
                        CODEUNIT.RUN(CODEUNIT::"Correct PstdSalesInv (Yes/No)",Rec);
                    end;
                }
                action(CancelInvoice)
                {
                    Caption = 'Cancel';
                    ToolTip = 'Create and post a sales credit memo that reverses this posted sales invoice. This posted sales invoice will be canceled.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Category6;
                    PromotedOnly = true;
                    Scope = Repeater;

                    trigger OnAction()
                    begin
                        CODEUNIT.RUN(CODEUNIT::"Cancel PstdSalesInv (Yes/No)",Rec);
                    end;
                }
                action(CreateCreditMemo)
                {
                    Caption = 'Create Corrective Credit Memo';
                    ToolTip = 'Create a credit memo for this posted invoice that you complete and post manually to reverse the posted invoice.';
                    ApplicationArea = Basic, Suite;
                    Image = CreateCreditMemo;
                    PromotedCategory = Category6;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        SalesHeader: Record "Sales Header";
                        CorrectPostedSalesInvoice: Codeunit "Correct Posted Sales Invoice";
                    begin
                        CorrectPostedSalesInvoice.CreateCreditMemoCopyDocument(Rec,SalesHeader);
                        PAGE.RUN(PAGE::"Sales Credit Memo",SalesHeader);
                    end;
                }
            }
            group(Action42)
            {
                Caption = 'Invoice';
                Image = Invoice;
                action(Action41)
                {
                    RunObject = page "Customer Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Customer';
                    ToolTip = 'View or edit detailed information about the customer.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "No." = field("Sell-to Customer No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Customer;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    Scope = Repeater;
                }
                action(ShowCreditMemo)
                {
                    Caption = 'Show Canceled/Corrective Credit Memo';
                    ToolTip = 'Open the posted sales credit memo that was created when you canceled the posted sales invoice. If the posted sales invoice is the result of a canceled sales credit memo, then canceled sales credit memo will open.';
                    ApplicationArea = Basic, Suite;
                    Enabled = Cancelled OR Corrective;
                    Image = CreditMemo;
                    PromotedCategory = Category4;
                    Scope = Repeater;

                    trigger OnAction()
                    begin
                        ShowCanceledOrCorrCrMemo;
                    end;
                }
            }
        }
    }

    var
        DocExchStatusStyle: Text;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        DocExchStatusVisible: Boolean;
        IsOfficeAddin: Boolean;

    trigger OnInit()
    begin
        DocExchStatusVisible := FALSE;
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        OfficeMgt: Codeunit "Office Management";
    begin
        SetSecurityFilterOnRespCenter;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        IF FINDFIRST THEN;
        IsOfficeAddin := OfficeMgt.IsAvailable;
    end;

    trigger OnAfterGetRecord()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        DocExchStatusStyle := GetDocExchStatusStyle;

        SalesInvoiceHeader.COPYFILTERS(Rec);
        SalesInvoiceHeader.SETFILTER("Document Exchange Status",'<>%1',"Document Exchange Status"::"Not Sent");
        DocExchStatusVisible := NOT SalesInvoiceHeader.ISEMPTY;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        DocExchStatusStyle := GetDocExchStatusStyle;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CRMIsCoupledToRecord := CRMIntegrationEnabled AND CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
    end;
}
