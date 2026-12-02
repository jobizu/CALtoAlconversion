page 56015 "Authentication Devices Card"
{
    Caption = 'Sales Order';
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = filter("Order"));
    PageType = Document;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Invoice,Request Approval';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the sales document. The field can be filled automatically or manually and can be set up to be invisible.';
                    ApplicationArea = All;
                    Visible = DocNoVisible;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    Caption = 'Customer';
                    ToolTip = 'Specifies the name of the customer who will receive the products and be billed by default.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        IF GETFILTER("Sell-to Customer No.") = xRec."Sell-to Customer No." THEN
                          IF "Sell-to Customer No." <> xRec."Sell-to Customer No." THEN
                            SETRANGE("Sell-to Customer No.");

                        IF ApplicationAreaMgmtFacadeBC29.IsFoundationEnabled THEN
                          SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);

                        CurrPage.UPDATE;
                    end;
                }
                group(Control190)
                {
                    Caption = 'Sell-to';
                    field("Sell-to Address"; "Sell-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address where the customer is located.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Sell-to Address 2"; "Sell-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Sell-to Post Code"; "Sell-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Sell-to City"; "Sell-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city where the customer is located.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Sell-to Contact No."; "Sell-to Contact No.")
                    {
                        Caption = 'Contact No.';
                        ToolTip = 'Specifies the number of the contact that the sales document will be sent to.';
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            IF GETFILTER("Sell-to Contact No.") = xRec."Sell-to Contact No." THEN
                              IF "Sell-to Contact No." <> xRec."Sell-to Contact No." THEN
                                SETRANGE("Sell-to Contact No.");
                        end;
                    }
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    Caption = 'Contact';
                    ToolTip = 'Specifies the name of the person to contact at the customer.';
                    ApplicationArea = Basic, Suite;
                }
                field("No. of Archived Versions"; "No. of Archived Versions")
                {
                    ToolTip = 'Specifies the number of archived versions for this sales document.';
                    Importance = Additional;
                }
                field("Document Date"; "Document Date")
                {
                    ToolTip = 'Specifies the date on which you created the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Posting Date"; "Posting Date")
                {
                    ToolTip = 'Specifies the date when the posting of the sales document will be recorded.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Order Date"; "Order Date")
                {
                    ToolTip = 'Specifies the date on which the exchange rate applies to prices listed in a foreign currency on the sales order.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    QuickEntry = false;
                }
                field("Due Date"; "Due Date")
                {
                    ToolTip = 'Specifies when the sales invoice must be paid.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Requested Delivery Date"; "Requested Delivery Date")
                {
                    ToolTip = 'Specifies the date that the customer has asked for the order to be delivered.';
                    ApplicationArea = Basic, Suite;
                }
                field("Promised Delivery Date"; "Promised Delivery Date")
                {
                    ToolTip = 'Specifies the date that you have promised to deliver the order, as a result of the Order Promising function.';
                    Importance = Additional;
                }
                field("External Document No."; "External Document No.")
                {
                    ToolTip = 'Specifies the number that the customer uses in their own system to refer to this sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    ShowMandatory = ExternalDocNoMandatory;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies the name of the salesperson who is assigned to the customer.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    QuickEntry = false;

                    trigger OnValidate()
                    begin
                        SalespersonCodeOnAfterValidate;
                    end;
                }
                field("Campaign No."; "Campaign No.")
                {
                    ToolTip = 'Specifies the number of the campaign that the document is linked to.';
                    Importance = Additional;
                }
                field("Opportunity No."; "Opportunity No.")
                {
                    ToolTip = 'Specifies the number of the opportunity that the sales quote is assigned to.';
                    ApplicationArea = RelationshipMgmt;
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    AccessByPermission = tabledata "Responsibility Center" = R;
                    ToolTip = 'Specifies the code of the responsibility center that is associated with the user, company, or vendor.';
                    Importance = Additional;
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    ToolTip = 'Specifies the ID of the user who is responsible for the document.';
                    Importance = Additional;
                }
                field("Job Queue Status"; "Job Queue Status")
                {
                    ToolTip = 'Specifies the status of a job queue entry or task that handles the posting of sales orders.';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = JobQueuesUsed;
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies whether the document is open, waiting to be approved, has been invoiced for prepayment, or has been released to the next stage of processing.';
                    Importance = Promoted;
                    QuickEntry = false;
                }
            }
            part(SalesLines; "Sales Order Subform")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = Basic, Suite;
                Enabled = "Sell-to Customer No." <> '';
                Editable = DynamicEditable;
                UpdatePropagation = Both;
            }
            group(Control1905885101)
            {
                Caption = 'Invoice Details';
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency of amounts on the sales document.';
                    ApplicationArea = Suite;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                        SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);
                    end;

                    trigger OnAssistEdit()
                    begin
                        CLEAR(ChangeExchangeRate);
                        IF "Posting Date" <> 0D THEN
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor","Posting Date")
                        ELSE
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor",WORKDATE);
                        IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
                          VALIDATE("Currency Factor",ChangeExchangeRate.GetParameter);
                          CurrPage.UPDATE;
                        END;
                        CLEAR(ChangeExchangeRate);
                    end;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ToolTip = 'Specifies the date you expect to ship items on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Quote No."; "Quote No.")
                {
                    ToolTip = 'Specifies the number of the sales quote that the sales order was created from. You can track the number to sales quote documents that you have printed, saved, or emailed.';
                    ApplicationArea = All;
                    Visible = ShowQuoteNo;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ToolTip = 'Specifies whether the unit price on the line should be displayed including or excluding VAT.';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        PricesIncludingVATOnAfterValid;
                    end;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ToolTip = 'Specifies the customer''s VAT specification to link transactions made for this customer to.';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        IF ApplicationAreaMgmtFacadeBC29.IsFoundationEnabled THEN
                          SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);

                        CurrPage.UPDATE;
                    end;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ToolTip = 'Specifies how the customer must pay for products on the sales document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        UpdatePaymentService;
                    end;
                }
                group(Control76)
                {
                    Visible = PaymentServiceVisible;
                    field(SelectedPayments; GetSelectedPaymentServicesText)
                    {
                        Caption = 'Payment Service';
                        ToolTip = 'Specifies the online payment service, such as PayPal, that customers can use to pay the sales document.';
                        ApplicationArea = All;
                        Enabled = PaymentServiceEnabled;
                        Editable = false;
                        MultiLine = true;

                        trigger OnAssistEdit()
                        begin
                            ChangePaymentServiceSetting;
                        end;
                    }
                }
                field("Transaction Type"; "Transaction Type")
                {
                    ToolTip = 'Specifies the type of transaction that the sales document represents, for the purpose of reporting to INTRASTAT.';
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the sales header.';

                    trigger OnValidate()
                    begin
                        ShortcutDimension1CodeOnAfterV;
                    end;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the dimension value code associated with the sales header.';

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ToolTip = 'Specifies the payment discount percentage granted if the customer pays on or before the date entered in the Pmt. Discount Date field.';
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ToolTip = 'Specifies the last date the customer can pay the invoice and still receive a payment discount.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Direct Debit Mandate ID"; "Direct Debit Mandate ID")
                {
                    ToolTip = 'Specifies the direct-debit mandate that the customer has signed to allow direct debit collection of payments.';
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location from where inventory items to the customer on the sales document are to be shipped by default.';
                }
                field("Shipping Time"; "Shipping Time")
                {
                    ToolTip = 'Specifies how long it takes from when the sales order is shipped from the warehouse to when the order is delivered.';
                    Importance = Additional;
                }
                field("Late Order Shipping"; "Late Order Shipping")
                {
                    ToolTip = 'Specifies that the shipment of one or more lines has been delayed, or that the shipment date is before the work date.';
                    Importance = Additional;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    ToolTip = 'Specifies if the customer accepts partial shipment of orders.';
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        IF "Shipping Advice" <> xRec."Shipping Advice" THEN
                          IF NOT CONFIRM(Text001,FALSE,FIELDCAPTION("Shipping Advice")) THEN
                            ERROR(Text002);
                    end;
                }
                field("Outbound Whse. Handling Time"; "Outbound Whse. Handling Time")
                {
                    ToolTip = 'Specifies the outbound warehouse handling time.';
                    Importance = Additional;
                }
            }
            group(Control1906801201)
            {
                Caption = 'Shipping and Billing';
                group(Control91)
                {
                    group(Control90)
                    {
                        field(ShippingOptions; ShipToOptions)
                        {
                            Caption = 'Ship-to';
                            ToolTip = 'Specifies the address that the products on the sales document are shipped to. Default (Sell-to Address): The same as the customer''s sell-to address. Alternate Ship-to Address: One of the customer''s alternate ship-to addresses. Custom Address: Any ship-to address that you specify in the fields below.';
                            ApplicationArea = Basic, Suite;

                            trigger OnValidate()
                            var
                                ShipToAddress: Record "Ship-to Address";
                                ShipToAddressList: Page "Ship-to Address List";
                            begin
                                CASE ShipToOptions OF
                                  ShipToOptions::"Default (Sell-to Address)":
                                    BEGIN
                                      VALIDATE("Ship-to Code",'');
                                      CopySellToAddressToShipToAddress;
                                    END;
                                  ShipToOptions::"Alternate Shipping Address":
                                    BEGIN
                                      ShipToAddress.SETRANGE("Customer No.","Sell-to Customer No.");
                                      ShipToAddressList.LOOKUPMODE := TRUE;
                                      ShipToAddressList.SETTABLEVIEW(ShipToAddress);

                                      IF ShipToAddressList.RUNMODAL = ACTION::LookupOK THEN BEGIN
                                        ShipToAddressList.GETRECORD(ShipToAddress);
                                        VALIDATE("Ship-to Code",ShipToAddress.Code);
                                      END ELSE
                                        ShipToOptions := ShipToOptions::"Custom Address";
                                    END;
                                  ShipToOptions::"Custom Address":
                                    VALIDATE("Ship-to Code",'');
                                END;
                            end;
                        }
                        group(Control4)
                        {
                            Visible = NOT (ShipToOptions = ShipToOptions::"Default (Sell-to Address)");
                            field("Ship-to Code"; "Ship-to Code")
                            {
                                Caption = 'Code';
                                ToolTip = 'Specifies the code for another shipment address than the customer''s own address, which is entered by default.';
                                ApplicationArea = Basic, Suite;
                                Importance = Promoted;
                                Editable = ShipToOptions = ShipToOptions::"Alternate Shipping Address";

                                trigger OnValidate()
                                begin
                                    IF (xRec."Ship-to Code" <> '') AND ("Ship-to Code" = '') THEN
                                      ERROR(EmptyShipToCodeErr);
                                end;
                            }
                            field("Ship-to Name"; "Ship-to Name")
                            {
                                Caption = 'Name';
                                ToolTip = 'Specifies the name that products on the sales document will be shipped to.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Address"; "Ship-to Address")
                            {
                                Caption = 'Address';
                                ToolTip = 'Specifies the address that products on the sales document will be shipped to.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Address 2"; "Ship-to Address 2")
                            {
                                Caption = 'Address 2';
                                ToolTip = 'Specifies additional address information.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Post Code"; "Ship-to Post Code")
                            {
                                Caption = 'Post Code';
                                ToolTip = 'Specifies the postal code.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to City"; "Ship-to City")
                            {
                                Caption = 'City';
                                ToolTip = 'Specifies the city that products on the sales document will be shipped to.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                            {
                                Caption = 'Country/Region';
                                ApplicationArea = Basic, Suite;
                                Importance = Additional;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Contact"; "Ship-to Contact")
                            {
                                Caption = 'Contact';
                                ToolTip = 'Specifies the name of the contact person at the address that products on the sales document will be shipped to.';
                                ApplicationArea = Basic, Suite;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                        }
                    }
                    group(Control77)
                    {
                        Caption = 'Shipment Method';
                        field("Shipment Method Code"; "Shipment Method Code")
                        {
                            Caption = 'Code';
                            ToolTip = 'Specifies how items on the sales document are shipped to the customer.';
                            ApplicationArea = Basic, Suite;
                            Importance = Additional;
                        }
                        field("Shipping Agent Code"; "Shipping Agent Code")
                        {
                            Caption = 'Agent';
                            ToolTip = 'Specifies which shipping agent is used to transport the items on the sales document to the customer.';
                            ApplicationArea = Suite;
                            Importance = Additional;
                        }
                        field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                        {
                            Caption = 'Agent Service';
                            ToolTip = 'Specifies the code that represents the default shipping agent service you are using for this sales order.';
                            ApplicationArea = Suite;
                            Importance = Additional;
                        }
                        field("Package Tracking No."; "Package Tracking No.")
                        {
                            ToolTip = 'Specifies the shipping agent''s package number.';
                            ApplicationArea = Suite;
                            Importance = Additional;
                        }
                    }
                }
                group(Control85)
                {
                    field(BillToOptions; BillToOptions)
                    {
                        Caption = 'Bill-to';
                        ToolTip = 'Specifies the customer that the sales invoice will be sent to. Default (Customer): The same as the customer on the sales invoice. Another Customer: Any customer that you specify in the fields below.';
                        ApplicationArea = Basic, Suite;

                        trigger OnValidate()
                        begin
                            IF BillToOptions = BillToOptions::"Default (Customer)" THEN
                              VALIDATE("Bill-to Customer No.","Sell-to Customer No.");
                        end;
                    }
                    group(Control82)
                    {
                        Visible = BillToOptions = BillToOptions::"Another Customer";
                        field("Bill-to Name"; "Bill-to Name")
                        {
                            Caption = 'Name';
                            ToolTip = 'Specifies the customer to whom you will send the sales invoice, when different from the customer that you are selling to.';
                            ApplicationArea = Basic, Suite;
                            Importance = Promoted;

                            trigger OnValidate()
                            begin
                                IF GETFILTER("Bill-to Customer No.") = xRec."Bill-to Customer No." THEN
                                  IF "Bill-to Customer No." <> xRec."Bill-to Customer No." THEN
                                    SETRANGE("Bill-to Customer No.");

                                IF ApplicationAreaMgmtFacadeBC29.IsFoundationEnabled THEN
                                  SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);

                                CurrPage.UPDATE;
                            end;
                        }
                        field("Bill-to Address"; "Bill-to Address")
                        {
                            Caption = 'Address';
                            ToolTip = 'Specifies the address of the customer that you will send the invoice to.';
                            ApplicationArea = Basic, Suite;
                            Importance = Additional;
                        }
                        field("Bill-to Address 2"; "Bill-to Address 2")
                        {
                            Caption = 'Address 2';
                            ToolTip = 'Specifies additional address information.';
                            ApplicationArea = Basic, Suite;
                            Importance = Additional;
                        }
                        field("Bill-to Post Code"; "Bill-to Post Code")
                        {
                            Caption = 'Post Code';
                            ToolTip = 'Specifies the postal code.';
                            ApplicationArea = Basic, Suite;
                            Importance = Additional;
                        }
                        field("Bill-to City"; "Bill-to City")
                        {
                            Caption = 'City';
                            ToolTip = 'Specifies the city you will send the invoice to.';
                            ApplicationArea = Basic, Suite;
                            Importance = Additional;
                        }
                        field("Bill-to Contact No."; "Bill-to Contact No.")
                        {
                            Caption = 'Contact No.';
                            ToolTip = 'Specifies the number of the contact the invoice will be sent to.';
                            Importance = Additional;
                        }
                        field("Bill-to Contact"; "Bill-to Contact")
                        {
                            Caption = 'Contact';
                            ToolTip = 'Specifies the name of the person you should contact at the customer who you are sending the invoice to.';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                }
            }
            group(Control1907468901)
            {
                Caption = 'Foreign Trade';
                field("EU 3-Party Trade"; "EU 3-Party Trade")
                {
                    ToolTip = 'Specifies whether the sales document is part of a three-party trade.';
                }
                field("Transaction Specification"; "Transaction Specification")
                {
                    ToolTip = 'Specifies a code for the sales document''s transaction specification, for the purpose of reporting to INTRASTAT.';
                }
                field("Transport Method"; "Transport Method")
                {
                    ToolTip = 'Specifies the transport method, for the purpose of reporting to INTRASTAT.';
                }
                field("Exit Point"; "Exit Point")
                {
                    ToolTip = 'Specifies the point of exit through which you ship the items out of your country/region, for reporting to Intrastat.';
                }
                field("Area"; "Area")
                {
                    ToolTip = 'Specifies the area of the customer''s address, for the purpose of reporting to INTRASTAT.';
                }
            }
            group(Control1900201301)
            {
                Caption = 'Prepayment';
                field("Prepayment %"; "Prepayment %")
                {
                    ToolTip = 'Specifies the prepayment percentage if you want to apply a prepayment to all lines on the sales order.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        Prepayment37OnAfterValidate;
                    end;
                }
                field("Compress Prepayment"; "Compress Prepayment")
                {
                    ToolTip = 'Specifies that prepayments on the sales order are combined if they have the same general ledger account for prepayments or the same dimensions.';
                }
                field("Prepmt. Payment Terms Code"; "Prepmt. Payment Terms Code")
                {
                    ToolTip = 'Specifies the code that represents the payment terms for prepayment invoices related to the sales document.';
                }
                field("Prepayment Due Date"; "Prepayment Due Date")
                {
                    ToolTip = 'Specifies when the prepayment invoice for this sales order is due.';
                    Importance = Promoted;
                }
                field("Prepmt. Payment Discount %"; "Prepmt. Payment Discount %")
                {
                    ToolTip = 'Specifies the payment discount percent granted on the prepayment if the customer pays on or before the date entered in the Prepmt. Pmt. Discount Date field.';
                }
                field("Prepmt. Pmt. Discount Date"; "Prepmt. Pmt. Discount Date")
                {
                    ToolTip = 'Specifies the last date the customer can pay the prepayment invoice and still receive a payment discount on the prepayment amount.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control35; "Pending Approval FactBox")
            {
                SubPageLink = "Table ID" = const(36), "Document Type" = field("Document Type"), "Document No." = field("No.");
                ApplicationArea = All;
                Visible = OpenApprovalEntriesExistForCurrUser;
            }
            part(Control1903720907; "Sales Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("Sell-to Customer No.");
            }
            part(Control1902018507; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No.");
                Visible = false;
            }
            part(Control1900316107; "Customer Details FactBox")
            {
                SubPageLink = "No." = field("Sell-to Customer No.");
            }
            part(Control1906127307; "Sales Line FactBox")
            {
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No."), "Line No." = field("Line No.");
                Provider = SalesLines;
                ApplicationArea = Suite;
            }
            part(Control1901314507; "Item Invoicing FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = SalesLines;
            }
            part(Control1906354007; "Approval FactBox")
            {
                SubPageLink = "Table ID" = const(36), "Document Type" = field("Document Type"), "Document No." = field("No.");
                Visible = false;
            }
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
                Visible = false;
                ShowFilter = false;
            }
            part(Control1907012907; "Resource Details FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = SalesLines;
                Visible = false;
            }
            part(Control1901796907; "Item Warehouse FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = SalesLines;
                Visible = false;
            }
            part(Control1907234507; "Sales Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No.");
                Visible = false;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                ApplicationArea = All;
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
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action59)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Statistics)
                {
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        Handled: Boolean;
                    begin
                        OnBeforeStatisticsAction(Rec,Handled);
                        IF NOT Handled THEN BEGIN
                          PAGE.RUNMODAL(PAGE::"Sales Order Statistics",Rec);
                          SalesCalcDiscountByType.ResetRecalculateInvoiceDisc(Rec);
                        END
                    end;
                }
                action(Action62)
                {
                    RunObject = page "Customer Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Card';
                    ToolTip = 'View or create the standard sales lines that are represented by the code on the recurring sales line.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "No." = field("Sell-to Customer No.");
                    Image = EditLines;
                }
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edits dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    Enabled = "No." <> '';
                    Image = Dimensions;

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
                    PromotedCategory = Category9;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Sales Header",Enum::"Approval Document Type".FromInteger("Document Type".AsInteger()),"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action63)
                {
                    RunObject = page "Sales Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
                action(Action11)
                {
                    AccessByPermission = tabledata "BOM Component" = R;
                    Caption = 'Assembly Orders';
                    Image = AssemblyOrder;

                    trigger OnAction()
                    var
                        AssembleToOrderLink: Record "Assemble-to-Order Link";
                    begin
                        AssembleToOrderLink.ShowAsmOrders(Rec);
                    end;
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics CRM';
                Visible = CRMIntegrationEnabled;
                action(CRMGoToSalesOrder)
                {
                    Caption = 'Sales Order';
                    ToolTip = 'View the selected sales order.';
                    ApplicationArea = Basic, Suite;
                    Enabled = CRMIntegrationEnabled AND CRMIsCoupledToRecord;
                    Image = CoupledOrder;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(RECORDID);
                    end;
                }
            }
            group(Action13)
            {
                Caption = 'Documents';
                Image = Documents;
                action(Action64)
                {
                    RunObject = page "Posted Sales Shipments";
                    Caption = 'S&hipments';
                    ToolTip = 'View a list of the sales shipments you have posted.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Image = Shipment;
                }
                action(Action65)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Invoices';
                    ToolTip = 'View the history of posted sales invoices that have been posted for the document.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Image = Invoice;
                }
            }
            group(Action15)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action150)
                {
                    RunObject = page "Warehouse Activity List";
                    Caption = 'In&vt. Put-away/Pick Lines';
                    RunPageView = sorting("Source Document", "Source No.", "Location Code");
                    RunPageLink = "Source Document" = const("Sales Order"), "Source No." = field("No.");
                    Image = PickLines;
                }
                action(Action168)
                {
                    RunObject = page "Whse. Shipment Lines";
                    Caption = 'Whse. Shipment Lines';
                    RunPageView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                    RunPageLink = "Source Type" = const(37), "Source Subtype" = field("Document Type"), "Source No." = field("No.");
                    Image = ShipmentLines;
                }
            }
            group(Action17)
            {
                Caption = 'Prepayment';
                Image = Prepayment;
                action(PagePostedSalesPrepaymentInvoices)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Prepa&yment Invoices';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentInvoice;
                }
                action(PagePostedSalesPrepaymentCrMemos)
                {
                    RunObject = page "Posted Sales Credit Memos";
                    Caption = 'Prepayment Credi&t Memos';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentCreditMemo;
                }
            }
        }
        area(Processing)
        {
            group(Action47)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category4;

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
                    ToolTip = 'Reject the approval request.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category4;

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
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;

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
                    ToolTip = 'View or add comments.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = ViewComments;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action21)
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
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = Status <> Status::Open;
                    Image = ReOpen;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualReopen(Rec);
                    end;
                }
            }
            group(Action66)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CreatePurchaseInvoice)
                {
                    Caption = 'Create Purchase Invoice';
                    ToolTip = 'Create a new purchase invoice so you can buy items from a vendor.';
                    ApplicationArea = Basic, Suite;
                    Promoted = false;
                    Image = NewPurchaseInvoice;

                    trigger OnAction()
                    var
                        SelectedSalesLine: Record "Sales Line";
                        PurchInvFromSalesInvoice: Codeunit "Purch. Doc. From Sales Doc.";
                    begin
                        CurrPage.SalesLines.PAGE.SETSELECTIONFILTER(SelectedSalesLine);
                        PurchInvFromSalesInvoice.CreatePurchaseInvoice(Rec,SelectedSalesLine);
                    end;
                }
                action(CalculateInvoiceDiscount)
                {
                    AccessByPermission = tabledata "Cust. Invoice Disc." = R;
                    Caption = 'Calculate &Invoice Discount';
                    ToolTip = 'Calculate the invoice discount that applies to the sales order.';
                    ApplicationArea = Basic, Suite;
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    begin
                        ApproveCalcInvDisc;
                        SalesCalcDiscountByType.ResetRecalculateInvoiceDisc(Rec);
                    end;
                }
                action(Action167)
                {
                    Ellipsis = true;
                    Caption = 'Get St&d. Cust. Sales Codes';
                    ToolTip = 'View a list of the standard sales codes that have been assigned to the current customer.';
                    ApplicationArea = Suite;
                    Image = CustomerCode;

                    trigger OnAction()
                    var
                        StdCustSalesCode: Record "Standard Customer Sales Code";
                    begin
                        StdCustSalesCode.InsertSalesLines(Rec);
                    end;
                }
                action(CopyDocument)
                {
                    Ellipsis = true;
                    Caption = 'Copy Document';
                    ToolTip = 'Copy document lines and header information from another sales document to this document. You can copy a posted sales invoice into a new sales invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        CopySalesDoc.SetSalesHeader(Rec);
                        CopySalesDoc.RUNMODAL;
                        CLEAR(CopySalesDoc);
                        IF GET("Document Type","No.") THEN;
                    end;
                }
                action(MoveNegativeLines)
                {
                    Ellipsis = true;
                    Caption = 'Move Negative Lines';
                    Image = MoveNegativeLines;

                    trigger OnAction()
                    begin
                        CLEAR(MoveNegSalesLines);
                        MoveNegSalesLines.SetSalesHeader(Rec);
                        MoveNegSalesLines.RUNMODAL;
                        MoveNegSalesLines.ShowDocument;
                    end;
                }
                action("Archive Document")
                {
                    Caption = 'Archi&ve Document';
                    Image = Archive;

                    trigger OnAction()
                    begin
                        ArchiveManagement.ArchiveSalesDocument(Rec);
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                action(Action204)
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
                group(IncomingDocument)
                {
                    Caption = 'Incoming Document';
                    // TODO: C/AL property not converted: ActionContainerType=NewDocumentItems
                    Image = Documents;
                    action(IncomingDocCard)
                    {
                        Caption = 'View Incoming Document';
                        ToolTip = 'View any incoming document records and file attachments that exist for the entry or document.';
                        ApplicationArea = Basic, Suite;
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
                        ApplicationArea = Basic, Suite;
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
                        ToolTip = 'Create an incoming document record by selecting a file to attach, and then link the incoming document record to the entry or document.';
                        ApplicationArea = Basic, Suite;
                        Enabled = NOT HasIncomingDocument;
                        Image = Attach;

                        trigger OnAction()
                        var
                            IncomingDocumentAttachment: Record "Incoming Document Attachment";
                        begin
                            IncomingDocumentAttachment.NewAttachmentFromSalesDocument(Rec);
                        end;
                    }
                    action(RemoveIncomingDoc)
                    {
                        Caption = 'Remove Incoming Document';
                        ToolTip = 'Remove incoming document records and file attachments.';
                        ApplicationArea = Basic, Suite;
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
            group(Action23)
            {
                Caption = 'Plan';
                Image = Planning;
                action(Action197)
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
                action(Action248)
                {
                    Caption = 'Demand Overview';
                    Image = Forecast;

                    trigger OnAction()
                    var
                        DemandOverview: Page "Demand Overview";
                    begin
                        DemandOverview.SetCalculationParameter(TRUE);
                        DemandOverview.SetParameters(0D,"Demand Order Source Type"::"Sales Demand","No.",'','');
                        DemandOverview.RUNMODAL;
                    end;
                }
                action(Action121)
                {
                    Caption = 'Pla&nning';
                    Image = Planning;

                    trigger OnAction()
                    var
                        SalesPlanForm: Page "Sales Order Planning";
                    begin
                        SalesPlanForm.SetSalesOrder("No.");
                        SalesPlanForm.RUNMODAL;
                    end;
                }
            }
            group(Action25)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Send an approval request.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;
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
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;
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
                action(Action148)
                {
                    AccessByPermission = tabledata "Posted Invt. Pick Header" = R;
                    Ellipsis = true;
                    Caption = 'Create Inventor&y Put-away/Pick';
                    Promoted = true;
                    Image = CreateInventoryPickup;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateInvtPutAwayPick;

                        IF NOT FIND('=><') THEN
                          INIT;
                    end;
                }
                action(Action149)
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
            group(Action73)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Ellipsis = true;
                    Caption = 'P&ost';
                    ToolTip = 'Finalize the document or journal by posting the amounts and quantities to the related accounts in your company books.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Category6;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post (Yes/No)",NavigateAfterPost::"Posted Document");
                    end;
                }
                action(PostAndNew)
                {
                    ShortcutKey = 'Shift+F9';
                    Ellipsis = true;
                    Caption = 'Post and New';
                    Promoted = true;
                    Image = PostOrder;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post (Yes/No)",NavigateAfterPost::"New Document");
                    end;
                }
                action(PostAndSend)
                {
                    Ellipsis = true;
                    Caption = 'Post and Send';
                    ToolTip = 'Finalize and prepare to send the document according to the customer''s sending profile, such as attached to an email. The Send document to window opens first so you can confirm or select a sending profile.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = PostMail;
                    PromotedCategory = Category6;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post and Send",NavigateAfterPost::Nowhere);
                    end;
                }
                action(Action74)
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
                action(Action7)
                {
                    Caption = 'Remove From Job Queue';
                    ToolTip = 'Remove the scheduled processing of this record from the job queue.';
                    ApplicationArea = All;
                    Visible = JobQueueVisible;
                    Image = RemoveLine;

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
                action(PreviewPosting)
                {
                    Caption = 'Preview Posting';
                    ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';
                    ApplicationArea = Basic, Suite;
                    Image = ViewPostedOrder;

                    trigger OnAction()
                    begin
                        ShowPreview;
                    end;
                }
                group(Action236)
                {
                    Caption = 'Prepa&yment';
                    Image = Prepayment;
                    action(Action231)
                    {
                        Ellipsis = true;
                        Caption = 'Prepayment &Test Report';
                        Image = PrepaymentSimulation;

                        trigger OnAction()
                        begin
                            ReportPrint.PrintSalesHeaderPrepmt(Rec);
                        end;
                    }
                    action(PostPrepaymentInvoice)
                    {
                        Ellipsis = true;
                        Caption = 'Post Prepayment &Invoice';
                        Image = PrepaymentPost;

                        trigger OnAction()
                        var
                            SalesPostYNPrepmt: Codeunit "Sales-Post Prepayment (Yes/No)";
                        begin
                            IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN
                              SalesPostYNPrepmt.PostPrepmtInvoiceYN(Rec,FALSE);
                        end;
                    }
                    action(Action237)
                    {
                        Ellipsis = true;
                        Caption = 'Post and Print Prepmt. Invoic&e';
                        Image = PrepaymentPostPrint;

                        trigger OnAction()
                        var
                            SalesPostYNPrepmt: Codeunit "Sales-Post Prepayment (Yes/No)";
                        begin
                            IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN
                              SalesPostYNPrepmt.PostPrepmtInvoiceYN(Rec,TRUE);
                        end;
                    }
                    action(PostPrepaymentCreditMemo)
                    {
                        Ellipsis = true;
                        Caption = 'Post Prepayment &Credit Memo';
                        Image = PrepaymentPost;

                        trigger OnAction()
                        var
                            SalesPostYNPrepmt: Codeunit "Sales-Post Prepayment (Yes/No)";
                        begin
                            IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN
                              SalesPostYNPrepmt.PostPrepmtCrMemoYN(Rec,FALSE);
                        end;
                    }
                    action(Action238)
                    {
                        Ellipsis = true;
                        Caption = 'Post and Print Prepmt. Cr. Mem&o';
                        Image = PrepaymentPostPrint;

                        trigger OnAction()
                        var
                            SalesPostYNPrepmt: Codeunit "Sales-Post Prepayment (Yes/No)";
                        begin
                            IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN
                              SalesPostYNPrepmt.PostPrepmtCrMemoYN(Rec,TRUE);
                        end;
                    }
                }
            }
            group(Action223)
            {
                Caption = '&Print';
                Image = Print;
                action(Action225)
                {
                    Ellipsis = true;
                    Caption = 'Work Order';
                    Image = Print;

                    trigger OnAction()
                    begin
                        DocPrint.PrintSalesOrder(Rec,Usage::"Work Order");
                    end;
                }
                action(Action5)
                {
                    Caption = 'Pick Instruction';
                    Image = Print;

                    trigger OnAction()
                    begin
                        DocPrint.PrintSalesOrder(Rec,Usage::"Pick Instruction");
                    end;
                }
            }
            group(Action31)
            {
                Caption = '&Order Confirmation';
                Image = Email;
                action(Action33)
                {
                    Ellipsis = true;
                    Caption = 'Email Confirmation';
                    ToolTip = 'Send a sales order confirmation by email. The attachment is sent as a .pdf.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Email;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        DocPrint.EmailSalesHeader(Rec);
                    end;
                }
                group(Action96)
                {
                    Visible = false;
                    action(Action224)
                    {
                        Ellipsis = true;
                        Caption = 'Print Confirmation';
                        ToolTip = 'Print a sales order confirmation.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        Visible = NOT IsOfficeHost;
                        Enabled = false;
                        Image = Print;
                        PromotedCategory = Process;
                        PromotedOnly = true;

                        trigger OnAction()
                        begin
                            DocPrint.PrintSalesOrder(Rec,Usage::"Order Confirmation");
                        end;
                    }
                }
            }
        }
    }

    var
        ApplicationAreaMgmtFacadeBC29: Codeunit "Application Area Mgmt. Facade";
        ApplicationAreaSetup: Record "Application Area Setup";
        CopySalesDoc: Report "Copy Sales Document";
        MoveNegSalesLines: Report "Move Negative Sales Lines";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        ArchiveManagement: Codeunit ArchiveManagement;
        SalesCalcDiscountByType: Codeunit "Sales - Calc Discount By Type";
        UserMgt: Codeunit "User Setup Management";
        ChangeExchangeRate: Page "Change Exchange Rate";
        Usage: Option "Order Confirmation","Work Order","Pick Instruction";
        NavigateAfterPost: Option "Posted Document","New Document",Nowhere;
        JobQueueVisible: Boolean;
        Text001: Label 'Do you want to change %1 in all related records in the warehouse?';
        Text002: Label 'The update has been interrupted to respect the warning.';
        DynamicEditable: Boolean;
        HasIncomingDocument: Boolean;
        DocNoVisible: Boolean;
        ExternalDocNoMandatory: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        ShowWorkflowStatus: Boolean;
        IsOfficeHost: Boolean;
        CanCancelApprovalForRecord: Boolean;
        JobQueuesUsed: Boolean;
        ShowQuoteNo: Boolean;
        DocumentIsPosted: Boolean;
        OpenPostedSalesOrderQst: Label 'The order has been posted and moved to the Posted Sales Invoices window.\\Do you want to open the posted invoice?';
        PaymentServiceVisible: Boolean;
        PaymentServiceEnabled: Boolean;
        ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address";
        BillToOptions: Option "Default (Customer)","Another Customer";
        EmptyShipToCodeErr: Label 'The Code field can only be empty if you select Custom Address in the Ship-to field.';

    local procedure Post(PostingCodeunitID: Integer; Navigate: Option)
    var
        SalesHeader: Record "Sales Header";
        LinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
        InstructionMgt: Codeunit "Instruction Mgt.";
    begin
        IF ApplicationAreaMgmtFacadeBC29.IsFoundationEnabled THEN
          LinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);

        SendToPosting(PostingCodeunitID);
        DocumentIsPosted := NOT SalesHeader.GET("Document Type","No.");

        IF "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" THEN
          CurrPage.CLOSE;
        CurrPage.UPDATE(FALSE);

        IF PostingCodeunitID <> CODEUNIT::"Sales-Post (Yes/No)" THEN
          EXIT;

        CASE Navigate OF
          NavigateAfterPost::"Posted Document":
            IF InstructionMgt.IsEnabled(InstructionMgt.ShowPostedConfirmationMessageCode) THEN
              ShowPostedConfirmationMessage;
          NavigateAfterPost::"New Document":
            IF DocumentIsPosted THEN BEGIN
              SalesHeader.INIT;
              SalesHeader.VALIDATE("Document Type",SalesHeader."Document Type"::Order);
              SalesHeader.INSERT(TRUE);
              PAGE.RUN(PAGE::"Sales Order",SalesHeader);
            END;
        END;
    end;

    local procedure ApproveCalcInvDisc()
    begin
        CurrPage.SalesLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure SalespersonCodeOnAfterValidate()
    begin
        CurrPage.SalesLines.PAGE.UpdateForm(TRUE);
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

    local procedure Prepayment37OnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure SetDocNoVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Reminder,FinChMemo;
    begin
        DocNoVisible := DocumentNoVisibility.SalesDocumentNoIsVisible(DocType::Order,"No.");
    end;

    local procedure SetExtDocNoMandatoryCondition()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SalesReceivablesSetup.GET;
        ExternalDocNoMandatory := SalesReceivablesSetup."Ext. Doc. No. Mandatory"
    end;

    local procedure ShowPreview()
    var
        SalesPostYesNo: Codeunit "Sales-Post (Yes/No)";
    begin
        SalesPostYesNo.Preview(Rec);
    end;

    local procedure SetControlVisibility()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        HasIncomingDocument := "Incoming Document Entry No." <> 0;
        SetExtDocNoMandatoryCondition;

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
    end;

    local procedure ShowPostedConfirmationMessage()
    var
        OrderSalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        InstructionMgt: Codeunit "Instruction Mgt.";
    begin
        IF NOT OrderSalesHeader.GET("Document Type","No.") THEN BEGIN
          SalesInvoiceHeader.SETRANGE("No.","Last Posting No.");
          IF SalesInvoiceHeader.FINDFIRST THEN
            IF InstructionMgt.ShowConfirm(OpenPostedSalesOrderQst,InstructionMgt.ShowPostedConfirmationMessageCode) THEN
              PAGE.RUN(PAGE::"Posted Sales Invoice",SalesInvoiceHeader);
        END;
    end;

    local procedure UpdatePaymentService()
    var
        PaymentServiceSetup: Record "Payment Service Setup";
    begin
        PaymentServiceVisible := PaymentServiceSetup.IsPaymentServiceVisible;
        PaymentServiceEnabled := PaymentServiceSetup.CanChangePaymentService(Rec);
    end;

    local procedure UpdateShipToBillToGroupVisibility()
    begin
        CASE TRUE OF
          ("Ship-to Code" = '') AND ShipToAddressEqualsSellToAddress:
            ShipToOptions := ShipToOptions::"Default (Sell-to Address)";
          ("Ship-to Code" = '') AND (NOT ShipToAddressEqualsSellToAddress):
            ShipToOptions := ShipToOptions::"Custom Address";
          "Ship-to Code" <> '':
            ShipToOptions := ShipToOptions::"Alternate Shipping Address";
        END;

        IF "Bill-to Customer No." = "Sell-to Customer No." THEN
          BillToOptions := BillToOptions::"Default (Customer)"
        ELSE
          BillToOptions := BillToOptions::"Another Customer";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStatisticsAction(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    begin
    end;

    trigger OnInit()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SetExtDocNoMandatoryCondition;

        JobQueuesUsed := SalesReceivablesSetup."Post & Print with Job Queue" OR SalesReceivablesSetup."Post with Job Queue";
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        OfficeMgt: Codeunit "Office Management";
    begin
        IF UserMgt.GetSalesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetSalesFilter);
          FILTERGROUP(0);
        END;

        SETRANGE("Date Filter",0D,WORKDATE - 1);

        SetDocNoVisible;

        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        IsOfficeHost := OfficeMgt.IsAvailable;

        IF "Quote No." <> '' THEN
          ShowQuoteNo := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlVisibility;
        UpdateShipToBillToGroupVisibility;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetSalesFilter;
        IF (NOT DocNoVisible) AND ("No." = '') THEN
          SetSellToCustomerFromFilter;

        SetDefaultPaymentServices;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF DocNoVisible THEN
          CheckCreditMaxBeforeInsert;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(ConfirmDeletion);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF NOT DocumentIsPosted THEN
          EXIT(ConfirmCloseUnposted);
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        DynamicEditable := CurrPage.EDITABLE;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CRMIsCoupledToRecord := CRMIntegrationEnabled AND CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);

        UpdatePaymentService;
    end;
}
