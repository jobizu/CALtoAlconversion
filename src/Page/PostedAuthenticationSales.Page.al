page 56017 "Posted Authentication Sales"
{
    Editable = false;
    Caption = 'Posted Sales Invoice';
    InsertAllowed = false;
    SourceTable = "Sales Invoice Header";
    PageType = Document;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Invoice,Correct';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the posted invoice number.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    Caption = 'Customer';
                    ToolTip = 'Specifies the name of the customer that you shipped the items on the invoice to.';
                    ApplicationArea = Basic, Suite;
                    TableRelation = Customer.Name;
                    Importance = Promoted;
                    Editable = false;
                }
                group(Control4)
                {
                    Caption = 'Sell-to';
                    field("Sell-to Address"; "Sell-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address of the customer that the items on the invoice were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Sell-to Address 2"; "Sell-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Sell-to Post Code"; "Sell-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Sell-to City"; "Sell-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city the items on the invoice were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Sell-to Contact No."; "Sell-to Contact No.")
                    {
                        Caption = 'Contact No.';
                        ToolTip = 'Specifies the number of the contact that the invoice was sent to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    Caption = 'Contact';
                    ToolTip = 'Specifies the name of the person to contact when you communicate with the customer who you shipped the items to.';
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                    ToolTip = 'Specifies the date on which you created the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ToolTip = 'Specifies the date on which the invoice was posted.';
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Due Date"; "Due Date")
                {
                    ToolTip = 'Specifies the date on which the invoice is due for payment.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;
                }
                group(Control3)
                {
                    Visible = DocExcStatusVisible;
                    field("Document Exchange Status"; "Document Exchange Status")
                    {
                        ToolTip = 'Specifies the status of the document if you are using a document exchange service to send it as an electronic document. The status values are reported by the document exchange service.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                        StyleExpr = DocExchStatusStyle;

                        trigger OnDrillDown()
                        begin
                            //DocExchStatusDrillDown; commented by Morris during upgrade
                        end;
                    }
                }
                field("Quote No."; "Quote No.")
                {
                    ToolTip = 'Specifies the number of the sales quote document if a quote was used to start the sales process.';
                    ApplicationArea = Basic, Suite;
                }
                field("Order No."; "Order No.")
                {
                    ToolTip = 'Specifies the number of the sales order that this invoice was posted from.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;
                }
                field("Pre-Assigned No."; "Pre-Assigned No.")
                {
                    ToolTip = 'Specifies the number of the sales document that the posted invoice was created for.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Editable = false;
                }
                field("External Document No."; "External Document No.")
                {
                    ToolTip = 'Specifies the external document number that is entered on the sales header that this line was posted from.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Editable = false;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies which salesperson is associated with the invoice.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    AccessByPermission = tabledata "Responsibility Center" = R;
                    ToolTip = 'Specifies the code of the responsibility center associated with the user who created the invoice, your company, or the customer in the sales invoice.';
                    Importance = Additional;
                    Editable = false;
                }
                field("No. Printed"; "No. Printed")
                {
                    ToolTip = 'Specifies how many times the invoice has been printed.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Editable = false;
                }
                field(Cancelled; Cancelled)
                {
                    ToolTip = 'Specifies if the posted sales invoice has been either corrected or canceled.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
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
                    Importance = Additional;
                    Style = Unfavorable;
                    StyleExpr = Corrective;

                    trigger OnDrillDown()
                    begin
                        ShowCancelledCreditMemo;
                    end;
                }
                field(Closed; Closed)
                {
                    ToolTip = 'Specifies if the posted invoice is paid. The check box will also be selected if a credit memo for the remaining amount has been applied.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                group(Control83)
                {
                    Caption = 'Work Description';
                    field(GetWorkDescription; GetWorkDescription)
                    {
                        Importance = Additional;
                        Editable = false;
                        MultiLine = true;
                        ShowCaption = false;
                    }
                }
            }
            part(SalesInvLines; "Posted Sales Invoice Subform")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = Basic, Suite;
            }
            group(Control16)
            {
                Caption = 'Invoice Details';
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency code of the invoice.';
                    ApplicationArea = Suite;
                    Importance = Promoted;
                    Editable = false;

                    trigger OnAssistEdit()
                    begin
                        ChangeExchangeRate.SetParameter("Currency Code","Currency Factor","Posting Date");
                        ChangeExchangeRate.EDITABLE(FALSE);
                        IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
                          "Currency Factor" := ChangeExchangeRate.GetParameter;
                          MODIFY;
                        END;
                        CLEAR(ChangeExchangeRate);
                    end;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ToolTip = 'Specifies the shipment date. It is copied from the Shipment Date field on the sales header and is used for planning purposes.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ToolTip = 'Specifies how the customer must pay for products on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Editable = false;
                }
                group(Control15)
                {
                    Visible = PaymentServiceVisible;
                    field(SelectedPayments; GetSelectedPaymentsText)
                    {
                        Caption = 'Payment Service';
                        ToolTip = 'Specifies the payment service, such as PayPal, that the sales invoice can be paid with.';
                        ApplicationArea = All;
                        Enabled = PaymentServiceEnabled;
                        Editable = false;
                        MultiLine = true;

                        trigger OnAssistEdit()
                        var
                            PaymentServiceSetup: Record "Payment Service Setup";
                        begin
                            PaymentServiceSetup.ChangePaymentServicePostedInvoice(Rec);
                            CurrPage.UPDATE(FALSE);
                        end;
                    }
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the invoice.';
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the invoice.';
                    Editable = false;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ToolTip = 'Specifies the payment discount percentage granted if payment is made by the date entered in the Pmt. Discount Date field.';
                    Editable = false;
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ToolTip = 'Specifies the date by which the invoice must be paid to obtain a payment discount.';
                    Importance = Additional;
                    Editable = false;
                }
                field("Direct Debit Mandate ID"; "Direct Debit Mandate ID")
                {
                    ToolTip = 'Specifies the direct-debit mandate that the customer has signed to allow direct debit collection of payments.';
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the code for the location from which the items were shipped.';
                    Importance = Additional;
                    Editable = false;
                }
            }
            group(Control53)
            {
                Caption = 'Shipping and Billing';
                group(Control80)
                {
                    Caption = 'Shipping Details';
                    field("Shipment Method Code"; "Shipment Method Code")
                    {
                        Caption = 'Method';
                        ToolTip = 'Specifies the code that represents the shipment method for the invoice.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Shipping Agent Code"; "Shipping Agent Code")
                    {
                        Caption = 'Agent';
                        ToolTip = 'Specifies which shipping agent is used to transport the items on the sales document to the customer.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Package Tracking No."; "Package Tracking No.")
                    {
                        ToolTip = 'Specifies the shipping agent''s package number.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                }
                group(Control1905885101)
                {
                    Caption = 'Ship-to';
                    field("Ship-to Code"; "Ship-to Code")
                    {
                        Caption = 'Address Code';
                        ToolTip = 'Specifies the address on purchase orders shipped with a drop shipment directly from the vendor to a customer.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        Editable = false;
                    }
                    field("Ship-to Name"; "Ship-to Name")
                    {
                        Caption = 'Name';
                        ToolTip = 'Specifies the name of the customer that the items were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                    field("Ship-to Address"; "Ship-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address that the items on the invoice were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                    field("Ship-to Address 2"; "Ship-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                    field("Ship-to Post Code"; "Ship-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                    field("Ship-to City"; "Ship-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city the items on the invoice were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                    field("Ship-to Contact"; "Ship-to Contact")
                    {
                        Caption = 'Contact';
                        ToolTip = 'Specifies the name of the person you regularly contact at the address that the items were shipped to.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                }
                group(Control60)
                {
                    Caption = 'Bill-to';
                    field("Bill-to Name"; "Bill-to Name")
                    {
                        Caption = 'Name';
                        ToolTip = 'Specifies the name of the customer that the invoice was sent to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        Editable = false;
                    }
                    field("Bill-to Address"; "Bill-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address of the customer that the invoice was sent to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Bill-to Address 2"; "Bill-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Bill-to Post Code"; "Bill-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Bill-to City"; "Bill-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city of the customer that the invoice was sent to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Bill-to Contact No."; "Bill-to Contact No.")
                    {
                        Caption = 'Contact No.';
                        ToolTip = 'Specifies the number of the contact the invoice was sent to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = false;
                    }
                    field("Bill-to Contact"; "Bill-to Contact")
                    {
                        Caption = 'Contact';
                        ToolTip = 'Specifies the name of the person you regularly contact when you communicate with the customer to whom the invoice was sent.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                    }
                }
            }
            group(Control1907468901)
            {
                Caption = 'Foreign Trade';
                field("EU 3-Party Trade"; "EU 3-Party Trade")
                {
                    ToolTip = 'Specifies whether the invoice was part of an EU 3-party trade transaction.';
                    Editable = false;
                }
                field("Transaction Specification"; "Transaction Specification")
                {
                    ToolTip = 'Specifies the transaction specification that was used in the invoice.';
                    Editable = false;
                }
                field("Transport Method"; "Transport Method")
                {
                    ToolTip = 'Specifies the transport method of the sales header that this line was posted from.';
                    Editable = false;
                }
                field("Exit Point"; "Exit Point")
                {
                    ToolTip = 'Specifies the code of the port of exit through which you shipped the items out of your country/region.';
                    Editable = false;
                }
                field("Area"; "Area")
                {
                    ToolTip = 'Specifies the area code used in the invoice.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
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
            group(Action55)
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
                action(Action57)
                {
                    RunObject = page "Sales Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = const("Posted Invoice"), "No." = field("No."), "Document Line No." = const(0);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                }
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edits dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action(Action112)
                {
                    AccessByPermission = tabledata "Posted Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Approvals;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ShowPostedApprovalEntries(RECORDID);
                    end;
                }
                separator(Action171)
                {
                }
                action(ChangePaymentService)
                {
                    Caption = 'Change Payment Service';
                    ToolTip = 'Change or add the payment service, such as PayPal Standard, that will be included on the sales document so the customer can quickly access the payment site.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Visible = PaymentServiceVisible;
                    PromotedIsBig = true;
                    Image = ElectronicPayment;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        PaymentServiceSetup: Record "Payment Service Setup";
                    begin
                        PaymentServiceSetup.ChangePaymentServicePostedInvoice(Rec);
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
                    ToolTip = 'Create a sales invoice in Dynamics CRM that is connected to this posted sales invoice.';
                    ApplicationArea = All;
                    Enabled = NOT CRMIsCoupledToRecord;
                    Image = NewSalesInvoice;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.CreateNewRecordInCRM(RECORDID,FALSE);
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
                ToolTip = 'Prepare to send the document according to the customer''s sending profile, such as attached to an email. The Send document to window opens first so you can confirm or select a sending profile.';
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
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SETSELECTIONFILTER(SalesInvHeader);
                    SalesInvHeader.PrintRecords(TRUE);
                end;
            }
            action(Email)
            {
                Caption = '&Email';
                ToolTip = 'Prepare to email the document. The Send Email window opens prefilled with the customer''s email address so you can add or edit information.';
                ApplicationArea = Basic, Suite;
                Image = Email;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SETSELECTIONFILTER(SalesInvHeader);
                    SalesInvHeader.EmailRecords(TRUE);
                end;
            }
            action(Action59)
            {
                Caption = '&Navigate';
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
                Image = Navigate;
                PromotedCategory = Category4;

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
                begin
                    ShowActivityLog;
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
                    ToolTip = '';
                    Enabled = HasIncomingDocument;
                    Image = ViewOrder;

                    trigger OnAction()
                    var
                        IncomingDocument: Record "Incoming Document";
                    begin
                        IncomingDocument.ShowCard("No.","Posting Date");
                    end;
                }
                action(SelectIncomingDoc)
                {
                    AccessByPermission = tabledata "Incoming Document" = R;
                    Caption = 'Select Incoming Document';
                    ToolTip = '';
                    Enabled = NOT HasIncomingDocument;
                    Image = SelectLineToApply;

                    trigger OnAction()
                    var
                        IncomingDocument: Record "Incoming Document";
                    begin
                        IncomingDocument.SelectIncomingDocumentForPostedDocument("No.","Posting Date",RECORDID);
                    end;
                }
                action(IncomingDocAttachFile)
                {
                    Ellipsis = true;
                    Caption = 'Create Incoming Document from File';
                    ToolTip = '';
                    Enabled = NOT HasIncomingDocument;
                    Image = Attach;

                    trigger OnAction()
                    var
                        IncomingDocumentAttachment: Record "Incoming Document Attachment";
                    begin
                        IncomingDocumentAttachment.NewAttachmentFromPostedDocument("No.","Posting Date");
                    end;
                }
            }
            group(Action41)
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
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        CorrectPstdSalesInvYesNo: Codeunit "Correct PstdSalesInv (Yes/No)";
                    begin
                        IF CorrectPstdSalesInvYesNo.CorrectInvoice(Rec) THEN
                          CurrPage.CLOSE;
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
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        CancelPstdSalesInvYesNo: Codeunit "Cancel PstdSalesInv (Yes/No)";
                    begin
                        IF CancelPstdSalesInvYesNo.CancelInvoice(Rec) THEN
                          CurrPage.CLOSE;
                    end;
                }
                action(CreateCreditMemo)
                {
                    Caption = 'Create Corrective Credit Memo';
                    ToolTip = 'Create a credit memo for this posted invoice that you complete and post manually to reverse the posted invoice.';
                    ApplicationArea = Basic, Suite;
                    Image = CreateCreditMemo;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        SalesHeader: Record "Sales Header";
                        CorrectPostedSalesInvoice: Codeunit "Correct Posted Sales Invoice";
                    begin
                        CorrectPostedSalesInvoice.CreateCreditMemoCopyDocument(Rec,SalesHeader);
                        PAGE.RUN(PAGE::"Sales Credit Memo",SalesHeader);
                        CurrPage.CLOSE;
                    end;
                }
            }
            group(Action51)
            {
                Caption = 'Invoice';
                Image = Invoice;
                action(Action49)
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
                }
                action(ShowCreditMemo)
                {
                    Caption = 'Show Canceled/Corrective Credit Memo';
                    ToolTip = 'Open the posted sales credit memo that was created when you canceled the posted sales invoice. If the posted sales invoice is the result of a canceled sales credit memo, then canceled sales credit memo will open.';
                    ApplicationArea = Basic, Suite;
                    Enabled = Cancelled OR Corrective;
                    Image = CreditMemo;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        ShowCanceledOrCorrCrMemo;
                    end;
                }
            }
        }
    }

    var
        SalesInvHeader: Record "Sales Invoice Header";
        ChangeExchangeRate: Page "Change Exchange Rate";
        HasIncomingDocument: Boolean;
        DocExchStatusStyle: Text;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        PaymentServiceVisible: Boolean;
        PaymentServiceEnabled: Boolean;
        DocExcStatusVisible: Boolean;
        IsOfficeAddin: Boolean;

    local procedure UpdatePaymentService()
    var
        PaymentServiceSetup: Record "Payment Service Setup";
    begin
        PaymentServiceVisible := PaymentServiceSetup.IsPaymentServiceVisible;
        PaymentServiceEnabled := PaymentServiceSetup.CanChangePaymentService(Rec);
    end;

    trigger OnInit()
    begin
        DocExcStatusVisible := TRUE;
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        OfficeMgt: Codeunit "Office Management";
    begin
        SetSecurityFilterOnRespCenter;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        IsOfficeAddin := OfficeMgt.IsAvailable;
        CurrPage.EDITABLE(FALSE);
    end;

    trigger OnAfterGetRecord()
    begin
        DocExchStatusStyle := GetDocExchStatusStyle;
    end;

    trigger OnAfterGetCurrRecord()
    var
        IncomingDocument: Record "Incoming Document";
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        HasIncomingDocument := IncomingDocument.PostedDocExists("No.","Posting Date");
        DocExchStatusStyle := GetDocExchStatusStyle;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CRMIsCoupledToRecord := CRMIntegrationEnabled AND CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
        UpdatePaymentService;
        DocExcStatusVisible := DocExchangeStatusIsSent;
    end;
}
