page 75032 "Vendor Page"
{
    Caption = 'Vendor Card';
    DeleteAllowed = false;
    SourceTable = Vendor;
    PageType = Card;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Approve,Request Approval,New Document,Navigate,Incoming Documents,Vendor';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                    Importance = Standard;
                    Visible = NoFieldVisible;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the vendor''s name. You can enter a maximum of 30 characters, both numbers and letters.';
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SAVERECORD;
                    end;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a vendor that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = Basic, Suite;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the vendor card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Balance (LCY)"; "Balance (LCY)")
                {
                    ToolTip = 'Specifies the total value of your completed purchases from the vendor in the current fiscal year. It is calculated from amounts excluding VAT on all completed purchase invoices and credit memos.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenVendorLedgerEntries(FALSE);
                    end;
                }
                field("Balance Due (LCY)"; "Balance Due (LCY)")
                {
                    ToolTip = 'Specifies the total value of your unpaid purchases from the vendor in the current fiscal year. It is calculated from amounts excluding VAT on all open purchase invoices and credit memos.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenVendorLedgerEntries(TRUE);
                    end;
                }
                field(Category; Category)
                {
                }
                field("Document Sending Profile"; "Document Sending Profile")
                {
                    ToolTip = 'Specifies the preferred method of sending documents to this vendor, so that you do not have to select a sending option every time that you post and send a document to the vendor. Documents to this vendor will be sent using the specified sending profile and will override the default document sending profile.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("IC Partner Code"; "IC Partner Code")
                {
                    ToolTip = 'Specifies the vendor''s IC partner code, if the vendor is one of your intercompany partners.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ToolTip = 'Specifies which purchaser is assigned to the vendor.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ToolTip = 'Specifies the code of the responsibility center, such as a distribution hub, that is associated with the involved user, company, customer, or vendor.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Supplier Category"; "Supplier Category")
                {
                }
                field("Special Category"; "Special Category")
                {
                }
                field("Disable Search by Name"; "Disable Search by Name")
                {
                    ToolTip = 'Specifies that you can change vendor name in the document.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
            }
            group(Control1902768601)
            {
                Caption = 'Address & Contact';
                group(AddressDetails)
                {
                    Caption = 'Address';
                    field(Address; Address)
                    {
                        ToolTip = 'Specifies the vendor''s address.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Address 2"; "Address 2")
                    {
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(City; City)
                    {
                        ToolTip = 'Specifies the vendor''s city.';
                        ApplicationArea = Basic, Suite;
                    }
                    group(Control199)
                    {
                        Visible = IsCountyVisible;
                        field(County; County)
                        {
                            ToolTip = 'Specifies the state, province or county as a part of the address.';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                    field("Post Code"; "Post Code")
                    {
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Country/Region Code"; "Country/Region Code")
                    {
                        ToolTip = 'Specifies the country/region of the address.';
                        ApplicationArea = Basic, Suite;

                        trigger OnValidate()
                        begin
                            IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
                        end;
                    }
                    field(ShowMap; ShowMapLbl)
                    {
                        ToolTip = 'Specifies you can view the vendor''s address on your preferred map website.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                        ShowCaption = false;

                        trigger OnDrillDown()
                        begin
                            CurrPage.UPDATE(TRUE);
                            DisplayMap;
                        end;
                    }
                }
                group(Control44)
                {
                    Caption = 'Contact';
                    field("Primary Contact No."; "Primary Contact No.")
                    {
                        Caption = 'Primary Contact Code';
                        ToolTip = 'Specifies the primary contact number for the vendor.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(Contact; Contact)
                    {
                        ToolTip = 'Specifies the name of the person you regularly contact when you do business with this vendor.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        Editable = ContactEditable;

                        trigger OnValidate()
                        begin
                            ContactOnAfterValidate;
                        end;
                    }
                    field("Phone No."; "Phone No.")
                    {
                        ToolTip = 'Specifies the vendor''s telephone number.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("E-Mail"; "E-Mail")
                    {
                        ExtendedDatatype = EMail;
                        ToolTip = 'Specifies the vendor''s email address.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Fax No."; "Fax No.")
                    {
                        ToolTip = 'Specifies the vendor''s fax number.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Home Page"; "Home Page")
                    {
                        ToolTip = 'Specifies the vendor''s web site.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Our Account No."; "Our Account No.")
                    {
                        ToolTip = 'Specifies your account number with the vendor, if you have one.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Language Code"; "Language Code")
                    {
                        ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                }
            }
            group(Control108)
            {
                Caption = 'Vendor Details';
                group(Control109)
                {
                    Caption = 'Business Details';
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("VAT Registration No."; "VAT Registration No.")
                {
                    ToolTip = 'Specifies the vendor''s VAT registration number.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    var
                        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
                    begin
                        VATRegistrationLogMgt.AssistEditVendorVATReg(Rec);
                    end;
                }
                field(GLN; GLN)
                {
                    ToolTip = 'Specifies the vendor in connection with electronic document receiving.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                    ToolTip = 'Specifies the number of a different vendor whom you pay for products delivered by the vendor on the vendor card.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Invoice Disc. Code"; "Invoice Disc. Code")
                {
                    ToolTip = 'Specifies the vendor''s invoice discount code. When you set up a new vendor card, the number you have entered in the No. field is automatically inserted.';
                    ApplicationArea = Basic, Suite;
                    NotBlank = true;
                    Importance = Additional;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ToolTip = 'Specifies if the Unit Price and Line Amount fields on document lines should be shown with or without VAT.';
                    ApplicationArea = Basic, Suite;
                }
                group(Control46)
                {
                    Caption = 'Posting Details';
                    field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                    {
                        ToolTip = 'Specifies the vendor''s trade type to link transactions made for this vendor with the appropriate general ledger account according to the general posting setup.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        ShowMandatory = true;
                    }
                    field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                    {
                        ToolTip = 'Specifies the VAT specification of the involved customer or vendor to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Vendor Posting Group"; "Vendor Posting Group")
                    {
                        ToolTip = 'Specifies the vendor''s market type to link business transactions made for the vendor with the appropriate account in the general ledger.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        ShowMandatory = true;
                    }
                }
                group(Control47)
                {
                    Caption = 'Foreign Trade';
                    field("Currency Code"; "Currency Code")
                    {
                        ToolTip = 'Specifies the currency code that is inserted by default when you create purchase documents or journal lines for the vendor.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                    }
                }
            }
            group(Control1901677601)
            {
                Caption = 'Payments';
                field("Prepayment %"; "Prepayment %")
                {
                    ToolTip = 'Specifies a prepayment percentage that applies to all orders for this vendor, regardless of the items or services on the order lines.';
                    ApplicationArea = Prepayments;
                    Importance = Additional;
                }
                field("Application Method"; "Application Method")
                {
                    ToolTip = 'Specifies how to apply payments to entries for this vendor.';
                    ApplicationArea = Basic, Suite;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ToolTip = 'Specifies how to make payment, such as with bank transfer, cash, or check.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field(Priority; Priority)
                {
                    ToolTip = 'Specifies the importance of the vendor when suggesting payments using the Suggest Vendor Payments function.';
                    ApplicationArea = Basic, Suite;
                }
                field("Block Payment Tolerance"; "Block Payment Tolerance")
                {
                    ToolTip = 'Specifies if the vendor allows payment tolerance.';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        IF "Block Payment Tolerance" THEN BEGIN
                          IF ConfirmManagement.GetResponseOrDefault(Text002,TRUE) THEN
                            PaymentToleranceMgt.DelTolVendLedgEntry(Rec);
                        END ELSE BEGIN
                          IF ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
                            PaymentToleranceMgt.CalcTolVendLedgEntry(Rec);
                        END;
                    end;
                }
                field("Preferred Bank Account Code"; "Preferred Bank Account Code")
                {
                    ToolTip = 'Specifies the vendor bank account that will be used by default on payment journal lines for export to a payment bank file.';
                    ApplicationArea = Basic, Suite;
                }
                field("Partner Type"; "Partner Type")
                {
                    ToolTip = 'Specifies if the vendor is a person or a company.';
                    ApplicationArea = Basic, Suite;
                }
                field("Cash Flow Payment Terms Code"; "Cash Flow Payment Terms Code")
                {
                    ToolTip = 'Specifies a payment term that will be used for calculating cash flow.';
                    ApplicationArea = Basic, Suite;
                }
                field("Creditor No."; "Creditor No.")
                {
                    ToolTip = 'Specifies the number of the vendor.';
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Control1901075901)
            {
                Caption = 'Receiving';
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the warehouse location where items from the vendor must be received by default.';
                    ApplicationArea = Location;
                    Importance = Promoted;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ToolTip = 'Specifies the delivery conditions of the related shipment, such as free on board (FOB).';
                    ApplicationArea = Suite;
                    Importance = Promoted;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    ToolTip = 'Specifies a date formula for the amount of time it takes to replenish the item.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Base Calendar Code"; "Base Calendar Code")
                {
                    DrillDown = false;
                    ToolTip = 'Specifies a customizable calendar for delivery planning that holds the vendor''s working days and holidays.';
                    ApplicationArea = Basic, Suite;
                }
                // BC29: 'Codeunit Microsoft.Foundation.Calendar."Calendar Management"' does not contain a definition for 'CustomizedCalendarExistText'
                // field("Customized Calendar"; CalendarMgmt.CustomizedCalendarExistText(CustomizedCalendar."Source Type"::Vendor,"No.",'',"Base Calendar Code"))
                // {
                    // Caption = 'Customized Calendar';
                    // ToolTip = 'Specifies if you have set up a customized calendar for the vendor.';
                    // ApplicationArea = Basic, Suite;
                    // Editable = false;

                    // trigger OnDrillDown()
                    // begin
                        // CurrPage.SAVERECORD;
                        // TESTFIELD("Base Calendar Code");
                        // CalendarMgmt.ShowCustomizedCalendar(CustomizedCalEntry."Source Type"::Vendor,"No.",'',"Base Calendar Code");
                    // end;
                // }
            }
        }
        area(FactBoxes)
        {
            part(Control82; "Vendor Picture")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
            }
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(23), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
            part(VendorStatisticsFactBox; "Vendor Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = All;
            }
            part(AgedAccPayableChart; "Aged Acc. Payable Chart")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
                Visible = IsOfficeAddin;
            }
            // BC29: Page 'Social Listening FactBox' is missing
            // part(Control17; "Social Listening FactBox")
            // {
                // SubPageLink = "Source Type" = const(Vendor), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningVisible;
            // }
            // BC29: Page 'Social Listening Setup FactBox' is missing
            // part(Control19; "Social Listening Setup FactBox")
            // {
                // SubPageLink = "Source Type" = const(Vendor), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningSetupVisible;
                // UpdatePropagation = Both;
            // }
            part(VendorHistBuyFromFactBox; "Vendor Hist. Buy-from FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
            part(VendorHistPayToFactBox; "Vendor Hist. Pay-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = All;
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
                ApplicationArea = RecordLinks;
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
            group(Action64)
            {
                Caption = 'Ven&dor';
                Image = Vendor;
                action(Action184)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(23), "No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category9;
                }
                action(Action87)
                {
                    RunObject = page "Vendor Bank Account List";
                    Caption = 'Bank Accounts';
                    ToolTip = 'View or set up the vendor''s bank accounts. You can set up any number of bank accounts for each vendor.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = BankAccount;
                    PromotedCategory = Category7;
                }
                action(ContactBtn)
                {
                    AccessByPermission = tabledata Contact = R;
                    Caption = 'C&ontact';
                    ToolTip = 'View or edit detailed information about the contact person at the vendor.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ContactPerson;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    begin
                        ShowContact;
                    end;
                }
                action(OrderAddresses)
                {
                    RunObject = page "Order Address List";
                    Caption = 'Order &Addresses';
                    ToolTip = 'View a list of alternate order addresses for the vendor.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Addresses;
                }
                action(Action68)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Vendor), "No." = field("No.");
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category9;
                }
                action(ApprovalEntries)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Action84)
                {
                    RunObject = page "Item References";
                    Caption = 'Cross References';
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Reference Type", "Reference Type No.");
                    RunPageLink = "Reference Type" = const(Vendor), "Reference Type No." = field("No.");
                    Promoted = true;
                    Image = Change;
                    PromotedCategory = Category9;
                }
                action(VendorReportSelections)
                {
                    Caption = 'Document Layouts';
                    ToolTip = 'Set up a layout for different types of documents such as invoices, quotes, and credit memos.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        CustomReportSelection: Record "Custom Report Selection";
                    begin
                        CustomReportSelection.SETRANGE("Source Type",DATABASE::Vendor);
                        CustomReportSelection.SETRANGE("Source No.","No.");
                        PAGE.RUNMODAL(PAGE::"Vendor Report Selections",CustomReportSelection);
                    end;
                }
                action(Attachments)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category9;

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
                action("Prequalified Categories")
                {
                    RunObject = page "Vendor Prequalification Entry";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = EntriesList;
                    PromotedCategory = Category4;
                }
                action("Special Group Entries")
                {
                    RunObject = page "Vendor Special Group Entry";
                    RunPageLink = "Vendor No" = field("No.");
                    Promoted = true;
                    Image = VoidRegister;
                    PromotedCategory = Category4;
                }
                action("Business Owners")
                {
                    RunObject = page "Vendor Business Owner";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = Payment;
                    PromotedCategory = Category4;
                }
                action("Vendor Classification")
                {
                    RunObject = page "Vendor Classification";
                    RunPageLink = "Vendor No" = field("No.");
                    Promoted = true;
                    Image = Category;
                    PromotedCategory = Category4;
                }
                action("Litigation History")
                {
                    RunObject = page "Vendor Past Experience";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = History;
                    PromotedCategory = Category4;
                }
                action("Client References")
                {
                    RunObject = page "Vendor Past Experience";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = Relationship;
                    PromotedCategory = Category4;
                }
                action("Proffesional Staff")
                {
                    RunObject = page "Vendor Professional Staff";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = SalesPerson;
                    PromotedCategory = Category4;
                }
                action("Works Awarded")
                {
                    RunObject = page "Vendor Works Awarded";
                    RunPageLink = "Vendor No" = field("No.");
                    Promoted = true;
                    Image = AgreementQuote;
                    PromotedCategory = Category4;
                }
                action("Certificates Expiry")
                {
                    RunObject = page "Vendor Certificate Expiry";
                    RunPageLink = "Vendor No" = field("No.");
                    Promoted = true;
                    Image = DueDate;
                    PromotedCategory = Category4;
                }
                action("Vendor Audited Balance Sheet")
                {
                    RunObject = page "Vendor Audited Balance Sheet";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = Balance;
                    PromotedCategory = Category4;
                }
                action("Vendor Audited Income Statement")
                {
                    RunObject = page "Vendor Audited Income Statemen";
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    Image = GLAccountBalance;
                    PromotedCategory = Category4;
                }
            }
            group(Action71)
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action(Action118)
                {
                    RunObject = page "Vendor Item Catalog";
                    Caption = 'Items';
                    ToolTip = 'Open the list of items that you trade in.';
                    ApplicationArea = Planning;
                    RunPageView = sorting("Vendor No.", "Item No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Item;
                }
                action(Action73)
                {
                    RunObject = page "Vend. Invoice Discounts";
                    Caption = 'Invoice &Discounts';
                    ToolTip = 'Set up different discounts that are applied to invoices for the vendor. An invoice discount is automatically granted to the vendor when the total on a sales invoice exceeds a certain amount.';
                    ApplicationArea = Suite;
                    RunPageLink = Code = field("Invoice Disc. Code");
                    Image = CalculateInvoiceDiscount;
                }
                action(Action72)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Prices';
                    ToolTip = 'View or set up different prices for items that you buy from the vendor. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Price;
                }
                action(Action116)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Line Discounts';
                    ToolTip = 'View or set up different discounts for items that you buy from the vendor. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = LineDiscount;
                }
                action(Action129)
                {
                    RunObject = page "Purchase Prepmt. Percentages";
                    Caption = 'Prepa&yment Percentages';
                    ToolTip = 'View or edit the percentages of the price that can be paid as a prepayment. ';
                    ApplicationArea = Prepayments;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action123)
                {
                    RunObject = page "Standard Vendor Purchase Codes";
                    Caption = 'Recurring Purchase Lines';
                    ToolTip = 'View or edit recurring purchase lines for the vendor.';
                    ApplicationArea = Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = CodesList;
                }
                action(Action78)
                {
                    RunObject = page "Text-to-Account Mapping Wksh.";
                    Caption = 'Mapping Text to Account';
                    ToolTip = 'Page mapping text to account';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = MapAccounts;
                }
            }
            group(Action5)
            {
                Caption = 'Documents';
                Image = Administration;
                action(Action74)
                {
                    RunObject = page "Purchase Quotes";
                    Caption = 'Quotes';
                    ToolTip = 'View a list of ongoing sales quotes.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category7;
                }
                action(Action75)
                {
                    RunObject = page "Purchase Order List";
                    Caption = 'Orders';
                    ToolTip = 'View a list of ongoing purchase orders for the vendor.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = Document;
                    PromotedCategory = Category7;
                }
                action(Action99)
                {
                    RunObject = page "Purchase Return Order List";
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders.';
                    ApplicationArea = PurchReturnOrder;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = ReturnOrder;
                    PromotedCategory = Category7;
                }
                action(Action21)
                {
                    RunObject = page "Blanket Purchase Orders";
                    Caption = 'Blanket Orders';
                    ToolTip = 'Open the list of ongoing blanket orders.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Image = BlanketOrder;
                }
            }
            group(Action7)
            {
                Caption = 'History';
                Image = History;
                action(Action70)
                {
                    RunObject = page "Vendor Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Vendor No.") order(descending);
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = VendorLedger;
                    PromotedCategory = Category9;
                }
                action(Action66)
                {
                    RunObject = page "Vendor Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category9;
                }
                action(Action69)
                {
                    RunObject = page "Vendor Purchases";
                    Caption = 'Purchases';
                    ToolTip = 'Shows a summary of vendor ledger entries. You select the time interval in the View by field. The Period column on the left contains a series of dates that are determined by the time interval you have selected.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Promoted = true;
                    Image = Purchase;
                    PromotedCategory = Category7;
                }
                action(Action67)
                {
                    RunObject = page "Vendor Entry Statistics";
                    Caption = 'Entry Statistics';
                    ToolTip = 'View entry statistics for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Image = EntryStatistics;
                }
                action(Action20)
                {
                    RunObject = page "Vend. Stats. by Curr. Lines";
                    Caption = 'Statistics by C&urrencies';
                    ToolTip = 'View statistics for vendors that use multiple currencies.';
                    ApplicationArea = Suite;
                    RunPageLink = "Vendor Filter" = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Date Filter" = field("Date Filter");
                    Image = Currencies;
                }
                action(Action6500)
                {
                    Caption = 'Item &Tracking Entries';
                    ToolTip = 'View serial or lot numbers that are assigned to items.';
                    ApplicationArea = ItemTracking;
                    Image = ItemTrackingLedger;

                    trigger OnAction()
                    var
                        ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                    begin
                        ItemTrackingDocMgt.ShowItemTrackingForEntity(2,"No.",'','','');
                    end;
                }
            }
        }
        area(Creation)
        {
            action(NewBlanketPurchaseOrder)
            {
                RunObject = page "Blanket Purchase Order";
                Caption = 'Blanket Purchase Order';
                ToolTip = 'Create a new blanket purchase order for the vendor.';
                ApplicationArea = Suite;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = false;
                Image = BlanketOrder;
                RunPageMode = Create;
            }
            action(NewPurchaseQuote)
            {
                RunObject = page "Purchase Quote";
                Caption = 'Purchase Quote';
                ToolTip = 'Create a new purchase quote for the vendor.';
                ApplicationArea = Suite;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = false;
                Image = Quote;
                RunPageMode = Create;
            }
            action(NewPurchaseInvoice)
            {
                RunObject = page "Purchase Invoice";
                Caption = 'Purchase Invoice';
                ToolTip = 'Create a new purchase invoice for items or services.';
                ApplicationArea = Basic, Suite;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = true;
                Visible = NOT IsOfficeAddin;
                Image = NewPurchaseInvoice;
                PromotedCategory = Category6;
                RunPageMode = Create;
            }
            action(NewPurchaseOrder)
            {
                RunObject = page "Purchase Order";
                Caption = 'Purchase Order';
                ToolTip = 'Create a new purchase order.';
                ApplicationArea = Suite;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = true;
                Visible = NOT IsOfficeAddin;
                Image = Document;
                PromotedCategory = Category6;
                RunPageMode = Create;
            }
            action(NewPurchaseCrMemo)
            {
                RunObject = page "Purchase Credit Memo";
                Caption = 'Purchase Credit Memo';
                ToolTip = 'Create a new purchase credit memo to revert a posted purchase invoice.';
                ApplicationArea = Basic, Suite;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = true;
                Visible = NOT IsOfficeAddin;
                Image = CreditMemo;
                PromotedCategory = Category6;
                RunPageMode = Create;
            }
            action(NewPurchaseReturnOrder)
            {
                RunObject = page "Purchase Return Order";
                Caption = 'Purchase Return Order';
                ToolTip = 'Create a new purchase return order for the vendor.';
                ApplicationArea = PurchReturnOrder;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Promoted = false;
                Image = ReturnOrder;
                RunPageMode = Create;
            }
            action(NewPurchaseInvoiceAddin)
            {
                Caption = 'Purchase Invoice';
                ToolTip = 'Create a new purchase invoice for items or services.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Visible = IsOfficeAddin;
                Image = NewPurchaseInvoice;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    CreateAndShowNewInvoice;
                end;
            }
            action(NewPurchaseOrderAddin)
            {
                Caption = 'Purchase Order';
                ToolTip = 'Create a new purchase order.';
                ApplicationArea = Suite;
                Promoted = true;
                Visible = IsOfficeAddin;
                Image = Document;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    CreateAndShowNewPurchaseOrder;
                end;
            }
            action(NewPurchaseCrMemoAddin)
            {
                Caption = 'Purchase Credit Memo';
                ToolTip = 'Create a new purchase credit memo to revert a posted purchase invoice.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Visible = IsOfficeAddin;
                Image = CreditMemo;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    CreateAndShowNewCreditMemo;
                end;
            }
        }
        area(Processing)
        {
            group(Action39)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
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
                    ToolTip = 'Reject the approval request.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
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
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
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
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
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
            group(Action31)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckVendorApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendVendorForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelVendorApprovalRequest(Rec);
                        WorkflowWebhookManagement.FindAndCancel(RECORDID);
                    end;
                }
                group(Flow)
                {
                    Caption = 'Flow';
                    action(CreateFlow)
                    {
                        Caption = 'Create a Flow';
                        ToolTip = 'Create a new Flow from a list of relevant Flow templates.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        Visible = IsSaaS;
                        Image = Flow;
                        PromotedCategory = Category5;

                        trigger OnAction()
                        var
                            FlowServiceManagement: Codeunit "Flow Service Management";
                            // BC29: Page 'Flow Template Selector' is missing
                            // FlowTemplateSelector: Page "Flow Template Selector";
                        begin
                            // Opens page 6400 where the user can use filtered templates to create new Flows.
                            // BC29: the Flow template selector was removed from BC29
                            // FlowTemplateSelector.SetSearchText(FlowServiceManagement.GetVendorTemplateFilter);
                            // BC29: the Flow template selector was removed from BC29
                            // FlowTemplateSelector.RUN;
                        end;
                    }
                    // BC29: Page 'Flow Selector' is missing
                    // action(SeeFlows)
                    // {
                        // RunObject = page "Flow Selector";
                        // Caption = 'See my Flows';
                        // ToolTip = 'View and configure Flows that you created.';
                        // ApplicationArea = Basic, Suite;
                        // Promoted = true;
                        // Image = Flow;
                        // PromotedCategory = Category5;
                    // }
                }
            }
            group(Action130)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Templates)
                {
                    RunObject = page "Config Templates";
                    Caption = 'Templates';
                    ToolTip = 'View or edit vendor templates.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Table ID" = const(23);
                    Image = Template;
                }
                action(ApplyTemplate)
                {
                    Ellipsis = true;
                    Caption = 'Apply Template';
                    ToolTip = 'Apply a template to update the entity with your standard settings for a certain type of entity.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ApplyTemplate;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        MiniVendorTemplate: Codeunit "Vendor Templ. Mgt.";
                    begin
                        MiniVendorTemplate.UpdateVendorFromTemplate(Rec);
                    end;
                }
                action(SaveAsTemplate)
                {
                    Ellipsis = true;
                    Caption = 'Save as Template';
                    ToolTip = 'Save the vendor card as a template that can be reused to create new vendor cards. Vendor templates contain preset information to help you fill fields on vendor cards.';
                    ApplicationArea = Basic, Suite;
                    Image = Save;

                    trigger OnAction()
                    var
                        TempMiniVendorTemplate: Codeunit "Vendor Templ. Mgt.";
                    begin
                        TempMiniVendorTemplate.SaveAsTemplate(Rec);
                    end;
                }
                action(MergeDuplicate)
                {
                    AccessByPermission = tabledata "Merge Duplicates Buffer" = RIMD;
                    Ellipsis = true;
                    Caption = 'Merge With';
                    ToolTip = 'Merge two vendor records into one. Before merging, review which field values you want to keep or override. The merge action cannot be undone.';
                    ApplicationArea = Basic, Suite;
                    Image = ItemSubstitution;

                    trigger OnAction()
                    var
                        TempMergeDuplicatesBuffer: Record "Merge Duplicates Buffer" temporary;
                    begin
                        TempMergeDuplicatesBuffer.Show(DATABASE::Vendor,"No.");
                    end;
                }
            }
            action(Action1902327104)
            {
                RunObject = page "Payment Journal";
                Ellipsis = true;
                Caption = 'Create Payments';
                ToolTip = 'View or edit the payment journal where you can register payments to vendors.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = PaymentJournal;
                PromotedCategory = Process;
            }
            action(Action1906371704)
            {
                RunObject = page "Purchase Journal";
                Caption = 'Purchase Journal';
                ToolTip = 'Post any purchase transaction for the vendor. ';
                ApplicationArea = Basic, Suite;
                Image = Journals;
            }
            action(PayVendor)
            {
                RunObject = page "Vendor Ledger Entries";
                Caption = 'Pay Vendor';
                ToolTip = 'Opens vendor ledger entries with invoices that have not been paid yet.';
                ApplicationArea = Basic, Suite;
                RunPageLink = "Vendor No." = field("No."), "Remaining Amount" = filter(< 0), "Applies-to ID" = filter(''), "Document Type" = filter(Payment);
                Promoted = true;
                PromotedIsBig = true;
                Image = SuggestVendorPayments;
                PromotedCategory = Process;
            }
            group(Action63)
            {
                Caption = 'Incoming Documents';
                Image = SendApprovalRequest;
                action(SendToIncomingDocuments)
                {
                    Ellipsis = true;
                    Caption = 'Send to Incoming Documents';
                    ToolTip = 'Send to Incoming Documents';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Visible = SendToIncomingDocumentVisible;
                    Enabled = SendToIncomingDocEnabled;
                    PromotedIsBig = true;
                    Image = SendElectronicDocument;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        OfficeMgt.InitiateSendToIncomingDocuments("No.");
                    end;
                }
                action(SendToOCR)
                {
                    Ellipsis = true;
                    Caption = 'Send To OCR';
                    ToolTip = 'Send To OCR';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Visible = SendToOCRVisible;
                    Enabled = SendToOCREnabled;
                    PromotedIsBig = true;
                    Image = SendElectronicDocument;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        OfficeMgt.InitiateSendToOCR("No.");
                    end;
                }
                action(SendIncomingDocApprovalRequest)
                {
                    AccessByPermission = tabledata "Approval Entry" = I;
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Visible = SendIncomingDocApprovalRequestVisible;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        OfficeMgt.InitiateSendApprovalRequest("No.");
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Action57)
            {
                Caption = 'Vendor - Summary Aging';
                ToolTip = 'View a summary of the payables owed to each vendor, divided into three time periods.';
                ApplicationArea = Basic, Suite;
                Promoted = false;
                Image = Report;

                trigger OnAction()
                begin
                    RunReport(REPORT::"Vendor - Summary Aging");
                end;
            }
            action(Action1905916106)
            {
                Caption = 'Vendor - Labels';
                ToolTip = 'View mailing labels with the vendors'' names and addresses.';
                ApplicationArea = Basic, Suite;
                Promoted = false;
                Image = Report;

                trigger OnAction()
                begin
                    RunReport(REPORT::"Vendor - Labels");
                end;
            }
            action(Action1904504206)
            {
                Caption = 'Vendor - Balance to Date';
                ToolTip = 'View a detail balance for selected vendors.';
                ApplicationArea = Basic, Suite;
                Promoted = false;
                Image = Report;

                trigger OnAction()
                begin
                    RunReport(REPORT::"Vendor - Balance to Date");
                end;
            }
            action(Action107)
            {
                Caption = 'Vendor Statement';
                Promoted = true;
                Image = Document;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    Vendor.SETRANGE("No.","No.");
                    REPORT.RUN(69036,TRUE,FALSE,Vendor);
                end;
            }
        }
    }

    var
        EnvironmentInformationBC29: Codeunit "Environment Information";
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        OfficeMgt: Codeunit "Office Management";
        CalendarMgmt: Codeunit "Calendar Management";
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        Text001: Label 'Do you want to allow payment tolerance for entries that are currently open?';
        Text002: Label 'Do you want to remove payment tolerance from entries that are currently open?';
        FormatAddress: Codeunit "Format Address";
        ContactEditable: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        ShowMapLbl: Label 'Show on Map';
        IsOfficeAddin: Boolean;
        CanCancelApprovalForRecord: Boolean;
        SendToOCREnabled: Boolean;
        SendToOCRVisible: Boolean;
        SendToIncomingDocEnabled: Boolean;
        SendIncomingDocApprovalRequestVisible: Boolean;
        SendToIncomingDocumentVisible: Boolean;
        NoFieldVisible: Boolean;
        NewMode: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        IsSaaS: Boolean;
        IsCountyVisible: Boolean;
        Vendor: Record Vendor;

    local procedure ActivateFields()
    begin
        SetSocialListeningFactboxVisibility;
        ContactEditable := "Primary Contact No." = '';
        IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
        IF OfficeMgt.IsAvailable THEN
          ActivateIncomingDocumentsFields;
    end;

    local procedure ContactOnAfterValidate()
    begin
        ActivateFields;
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetVendFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    local procedure SetVendorNoVisibilityOnFactBoxes()
    begin
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorHistBuyFromFactBox.PAGE.SetVendorNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorHistPayToFactBox.PAGE.SetVendorNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorStatisticsFactBox.PAGE.SetVendorNoVisibility(FALSE);
    end;

    local procedure RunReport(ReportNumber: Integer)
    var
        Vendor: Record Vendor;
    begin
        Vendor.SETRANGE("No.","No.");
        REPORT.RUNMODAL(ReportNumber,TRUE,TRUE,Vendor);
    end;

    local procedure ActivateIncomingDocumentsFields()
    var
        IncomingDocument: Record "Incoming Document";
    begin
        IF OfficeMgt.OCRAvailable THEN BEGIN
          SendToIncomingDocumentVisible := TRUE;
          SendToIncomingDocEnabled := OfficeMgt.EmailHasAttachments;
          SendToOCREnabled := OfficeMgt.EmailHasAttachments;
          SendToOCRVisible := IncomingDocument.OCRIsEnabled AND NOT IsIncomingDocApprovalsWorkflowEnabled;
          SendIncomingDocApprovalRequestVisible := IsIncomingDocApprovalsWorkflowEnabled;
        END;
    end;

    local procedure IsIncomingDocApprovalsWorkflowEnabled(): Boolean
    var
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
        WorkflowDefinition: Query "Workflow Definition";
    begin
        WorkflowDefinition.SETRANGE(Table_ID,DATABASE::"Incoming Document");
        WorkflowDefinition.SETRANGE(Entry_Point,TRUE);
        WorkflowDefinition.SETRANGE(Enabled,TRUE);
        WorkflowDefinition.SETRANGE(Type,WorkflowDefinition.Type::"Event");
        WorkflowDefinition.SETRANGE(Function_Name,WorkflowEventHandling.RunWorkflowOnSendIncomingDocForApprovalCode);
        WorkflowDefinition.OPEN;
        WHILE WorkflowDefinition.READ DO
          EXIT(TRUE);

        EXIT(FALSE);
    end;

    local procedure CreateVendorFromTemplate()
    var
        MiniVendorTemplate: Codeunit "Vendor Templ. Mgt.";
        Vendor: Record Vendor;
        VATRegNoSrvConfig: Record "VAT Reg. No. Srv Config";
        ConfigTemplateHeader: Record "Config. Template Header";
        EUVATRegistrationNoCheck: Page "EU VAT Registration No Check";
        VendorRecRef: RecordRef;
    begin
        OnBeforeCreateVendorFromTemplate(NewMode);

        IF NewMode THEN BEGIN
          IF MiniVendorTemplate.InsertVendorFromTemplate(Vendor) THEN BEGIN
            IF VATRegNoSrvConfig.VATRegNoSrvIsEnabled THEN
              IF Vendor."Validate EU Vat Reg. No." THEN BEGIN
                EUVATRegistrationNoCheck.SetRecordRef(Vendor);
                COMMIT;
                EUVATRegistrationNoCheck.RUNMODAL;
                EUVATRegistrationNoCheck.GetRecordRef(VendorRecRef);
                VendorRecRef.SETTABLE(Vendor);
              END;
            COPY(Vendor);
            CurrPage.UPDATE;
          END ELSE BEGIN
            ConfigTemplateHeader.SETRANGE("Table ID",DATABASE::Vendor);
            ConfigTemplateHeader.SETRANGE(Enabled,TRUE);
            IF NOT ConfigTemplateHeader.ISEMPTY THEN
              CurrPage.CLOSE;
          END;
          NewMode := FALSE;
        END;
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.VendorNoIsVisible;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateVendorFromTemplate(var NewMode: Boolean)
    begin
    end;

    trigger OnInit()
    begin
        SetVendorNoVisibilityOnFactBoxes;

        ContactEditable := TRUE;
    end;

    trigger OnOpenPage()
    var
        PermissionManager: Codeunit "Permission Manager";
    begin
        ActivateFields;
        IsOfficeAddin := OfficeMgt.IsAvailable;
        SetNoFieldVisible;
        IsSaaS := EnvironmentInformationBC29.IsSaaS();
    end;

    trigger OnAfterGetRecord()
    begin
        ActivateFields;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        IF GUIALLOWED THEN
          IF "No." = '' THEN
            IF DocumentNoVisibility.VendorNoSeriesIsDefault THEN
              NewMode := TRUE;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CreateVendorFromTemplate;
        ActivateFields;
        OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
        WorkflowWebhookManagement.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);

        IF "No." <> '' THEN
          CurrPage.AgedAccPayableChart.PAGE.UpdateChartForVendor("No.");
    end;
}
