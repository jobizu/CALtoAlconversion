page 90008 "Directors List"
{
    Editable = false;
    Caption = 'Vendors';
    ApplicationArea = Basic, Suite;
    DeleteAllowed = false;
    SourceTable = Vendor;
    SourceTableView = where("Vendor Type" = filter(Director));
    PageType = List;
    UsageCategory = Lists;
    QueryCategory = 'Vendor List';
    CardPageId = "Vendor Card";
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,New Document,Vendor,Navigate';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the vendor''s name. You can enter a maximum of 30 characters, both numbers and letters.';
                    ApplicationArea = All;
                }
                field("Balance (LCY)"; "Balance (LCY)")
                {
                    ToolTip = 'Specifies the total value of your completed purchases from the vendor in the current fiscal year. It is calculated from amounts excluding VAT on all completed purchase invoices and credit memos.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        OpenVendorLedgerEntries(FALSE);
                    end;
                }
                field("Balance Due (LCY)"; "Balance Due (LCY)")
                {
                    ToolTip = 'Specifies the total value of your unpaid purchases from the vendor in the current fiscal year. It is calculated from amounts excluding VAT on all open purchase invoices and credit memos.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        OpenVendorLedgerEntries(TRUE);
                    end;
                }
                field("onboarded Year"; "onboarded Year")
                {
                }
                field("Vendor Posting Group"; "Vendor Posting Group")
                {
                    ToolTip = 'Specifies the vendor''s market type to link business transactions made for the vendor with the appropriate account in the general ledger.';
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the vendor''s trade type to link transactions made for this vendor with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved customer or vendor to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ToolTip = 'Specifies the code of the responsibility center, such as a distribution hub, that is associated with the involved user, company, customer, or vendor.';
                    ApplicationArea = Advanced;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the warehouse location where items from the vendor must be received by default.';
                    ApplicationArea = Location;
                    Visible = false;
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the vendor''s telephone number.';
                    ApplicationArea = Basic, Suite;
                }
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the vendor''s fax number.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("IC Partner Code"; "IC Partner Code")
                {
                    ToolTip = 'Specifies the vendor''s intercompany partner code.';
                    ApplicationArea = Intercompany;
                    Visible = false;
                }
                field(Contact; Contact)
                {
                    ToolTip = 'Specifies the name of the person you regularly contact when you do business with this vendor.';
                    ApplicationArea = Basic, Suite;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ToolTip = 'Specifies which purchaser is assigned to the vendor.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Fin. Charge Terms Code"; "Fin. Charge Terms Code")
                {
                    ToolTip = 'Specifies the code for the involved finance charges in case of late payment.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency code that is inserted by default when you create purchase documents or journal lines for the vendor.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Language Code"; "Language Code")
                {
                    ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a vendor that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the vendor card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Application Method"; "Application Method")
                {
                    ToolTip = 'Specifies how to apply payments to entries for this vendor.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Location Code2"; "Location Code")
                {
                    ToolTip = 'Specifies the warehouse location where items from the vendor must be received by default.';
                    ApplicationArea = Location;
                    Visible = false;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ToolTip = 'Specifies the delivery conditions of the related shipment, such as free on board (FOB).';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    ToolTip = 'Specifies a date formula for the amount of time it takes to replenish the item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Base Calendar Code"; "Base Calendar Code")
                {
                    ToolTip = 'Specifies a customizable calendar for delivery planning that holds the vendor''s working days and holidays.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Payments (LCY)"; "Payments (LCY)")
                {
                    ToolTip = 'Specifies the sum of payments paid to the vendor.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("Power BI Embedded Report Part"; "Power BI Embedded Report Part")
            {
                Caption = 'Power BI Reports';
                ApplicationArea = Basic, Suite;
                Visible = PowerBIVisible;
            }
            // BC29: Page 'Social Listening FactBox' is missing
            // part(Control14; "Social Listening FactBox")
            // {
                // SubPageLink = "Source Type" = const(Vendor), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningVisible;
            // }
            // BC29: Page 'Social Listening Setup FactBox' is missing
            // part(Control15; "Social Listening Setup FactBox")
            // {
                // SubPageLink = "Source Type" = const(Vendor), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningSetupVisible;
                // UpdatePropagation = Both;
            // }
            part(VendorDetailsFactBox; "Vendor Details FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(VendorStatisticsFactBox; "Vendor Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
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
            group(Action16)
            {
                Caption = 'Ven&dor';
                Image = Vendor;
                group(Action44)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(DimensionsSingle)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(23), "No." = field("No.");
                        Promoted = true;
                        Image = Dimensions;
                        PromotedCategory = Category5;
                    }
                    action(DimensionsMultiple)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Promoted = true;
                        Image = DimensionSets;
                        PromotedCategory = Category5;

                        trigger OnAction()
                        var
                            Vend: Record Vendor;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(Vend);
                            DefaultDimMultiple.SetMultiRecord(Vend,FIELDNO("No."));
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                action(Action54)
                {
                    RunObject = page "Vendor Bank Account List";
                    Caption = 'Bank Accounts';
                    ToolTip = 'Open the list of the vendor''s bank accounts';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = BankAccount;
                }
                action(Action56)
                {
                    AccessByPermission = tabledata Contact = R;
                    Caption = 'C&ontact';
                    ToolTip = 'View or edit detailed information about the contact person at the vendor.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = ContactPerson;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    begin
                        ShowContact;
                    end;
                }
                separator(Action55)
                {
                }
                action(OrderAddresses)
                {
                    RunObject = page "Order Address List";
                    Caption = 'Order &Addresses';
                    ToolTip = 'View or edit alternate addresses for the vendor.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Addresses;
                }
                action(Action20)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Vendor), "No." = field("No.");
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category5;
                }
                action(Action62)
                {
                    RunObject = page "Item References";
                    Caption = 'Cross Re&ferences';
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Reference Type", "Reference Type No.");
                    RunPageLink = "Reference Type" = const(Vendor), "Reference Type No." = field("No.");
                    Promoted = true;
                    Image = Change;
                    PromotedCategory = Category5;
                }
                action(ApprovalEntries)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
            }
            group(Action23)
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action(Action66)
                {
                    RunObject = page "Vendor Item Catalog";
                    Caption = 'Items';
                    ToolTip = 'Open the list of items that you trade in.';
                    ApplicationArea = Planning;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Item;
                }
                action(Action25)
                {
                    RunObject = page "Vend. Invoice Discounts";
                    Caption = 'Invoice &Discounts';
                    ToolTip = 'Set up different discounts that are applied to invoices for the vendor. An invoice discount is automatically granted to the vendor when the total on a sales invoice exceeds a certain amount.';
                    ApplicationArea = Advanced;
                    RunPageLink = Code = field("Invoice Disc. Code");
                    Image = CalculateInvoiceDiscount;
                }
                action(Action24)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Prices';
                    ToolTip = 'View or set up different prices for items that you buy from the vendor. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = Price;
                }
                action(Action64)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Line Discounts';
                    ToolTip = 'View or set up different discounts for items that you buy from the vendor. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = LineDiscount;
                }
                action(Action70)
                {
                    RunObject = page "Purchase Prepmt. Percentages";
                    Caption = 'Prepa&yment Percentages';
                    ToolTip = 'View or edit the percentages of the price that can be paid as a prepayment. ';
                    ApplicationArea = Prepayments;
                    RunPageView = sorting("Vendor No.");
                    RunPageLink = "Vendor No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action67)
                {
                    RunObject = page "Standard Vendor Purchase Codes";
                    Caption = 'Recurring Purchase Lines';
                    ToolTip = 'View or edit recurring purchase lines for the vendor.';
                    ApplicationArea = Suite;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = CodesList;
                }
                action(Action38)
                {
                    RunObject = page "Text-to-Account Mapping Wksh.";
                    Caption = 'Mapping Text to Account';
                    ToolTip = 'Page mapping text to account';
                    ApplicationArea = Advanced;
                    RunPageLink = "Vendor No." = field("No.");
                    Image = MapAccounts;
                }
            }
            group(Action11)
            {
                Caption = 'Documents';
                Image = Administration;
                action(Action26)
                {
                    RunObject = page "Purchase Quotes";
                    Caption = 'Quotes';
                    ToolTip = 'View a list of ongoing sales quotes.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category6;
                }
                action(Action27)
                {
                    RunObject = page "Purchase Order List";
                    Caption = 'Orders';
                    ToolTip = 'View a list of ongoing purchase orders for the vendor.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = Document;
                    PromotedCategory = Category6;
                }
                action(Action63)
                {
                    RunObject = page "Purchase Return Order List";
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders.';
                    ApplicationArea = PurchReturnOrder;
                    RunPageView = sorting("Document Type", "Buy-from Vendor No.");
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    Promoted = true;
                    Image = ReturnOrder;
                    PromotedCategory = Category6;
                }
                action(Action58)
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
            group(Action13)
            {
                Caption = 'History';
                Image = History;
                action(Action22)
                {
                    RunObject = page "Vendor Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Vendor No.") order(descending);
                    RunPageLink = "Vendor No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = VendorLedger;
                    PromotedCategory = Category5;
                }
                action(Action18)
                {
                    RunObject = page "Vendor Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category5;
                }
                action(Action21)
                {
                    RunObject = page "Vendor Purchases";
                    Caption = 'Purchases';
                    ToolTip = 'Shows a summary of vendor ledger entries. You select the time interval in the View by field. The Period column on the left contains a series of dates that are determined by the time interval you have selected.';
                    ApplicationArea = Advanced;
                    RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Image = Purchase;
                }
                action(Action19)
                {
                    RunObject = page "Vendor Entry Statistics";
                    Caption = 'Entry Statistics';
                    ToolTip = 'View entry statistics for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Image = EntryStatistics;
                }
                action(Action57)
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
                Image = NewPurchaseInvoice;
                PromotedCategory = Category4;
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
                Image = Document;
                PromotedCategory = Category4;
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
                Image = CreditMemo;
                PromotedCategory = Category4;
                RunPageMode = Create;
            }
            action(NewPurchaseReturnOrder)
            {
                RunObject = page "Purchase Return Order";
                Caption = 'Purchase Return Order';
                ToolTip = 'Create a new purchase return order for the vendor.';
                ApplicationArea = PurchReturnOrder;
                RunPageLink = "Buy-from Vendor No." = field("No.");
                Image = ReturnOrder;
                RunPageMode = Create;
            }
        }
        area(Processing)
        {
            group(Action30)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Suite;
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;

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
                    ApplicationArea = Suite;
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelVendorApprovalRequest(Rec);
                        WorkflowWebhookManagement.FindAndCancel(RECORDID);
                    end;
                }
            }
            action(Action1902327104)
            {
                RunObject = page "Payment Journal";
                Caption = 'Payment Journal';
                ToolTip = 'View or edit the payment journal where you can register payments to vendors.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = PaymentJournal;
                PromotedCategory = Category6;
            }
            action(Action1906371704)
            {
                RunObject = page "Purchase Journal";
                Caption = 'Purchase Journal';
                ToolTip = 'Post any purchase transaction for the vendor. ';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = Journals;
                PromotedCategory = Category6;
            }
            action(ApplyTemplate)
            {
                Ellipsis = true;
                Caption = 'Apply Template';
                ToolTip = 'Apply a template to update one or more entities with your standard settings for a certain type of entity.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = ApplyTemplate;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Vendor: Record Vendor;
                    MiniVendorTemplate: Codeunit "Vendor Templ. Mgt.";
                begin
                    CurrPage.SETSELECTIONFILTER(Vendor);
                    MiniVendorTemplate.UpdateVendorsFromTemplate(Vendor);
                end;
            }
            action(PayVendor)
            {
                RunObject = page "Vendor Ledger Entries";
                Caption = 'Pay Vendor';
                ToolTip = 'Opens vendor ledger entries for the selected vendor with invoices that have not been paid yet.';
                ApplicationArea = Basic, Suite;
                RunPageLink = "Vendor No." = field("No."), "Remaining Amount" = filter(< 0), "Applies-to ID" = filter(''), "Document Type" = filter(Payment);
                Promoted = true;
                PromotedIsBig = true;
                Image = SuggestVendorPayments;
                PromotedCategory = Process;
            }
            group(Action46)
            {
                Caption = 'Display';
                action(ReportFactBoxVisibility)
                {
                    Caption = 'Show/Hide Power BI Reports';
                    ToolTip = 'Select if the Power BI FactBox is visible or not.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;

                    trigger OnAction()
                    begin
                        // save visibility value into the table
                        PowerBIVisible := NOT PowerBIVisible;
                    end;
                }
            }
            group(Action50)
            {
                Caption = 'OCR';
                action(Resync)
                {
                    Caption = 'Resync all Vendors';
                    ToolTip = 'Synchronize vendors and vendor bank accounts with the OCR service.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Visible = ResyncVisible;
                    Image = CopyFromChartOfAccounts;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ReadSoftOCRMasterDataSync.SyncMasterData(TRUE,FALSE);
                    end;
                }
            }
        }
        area(Reporting)
        {
            group(Action3)
            {
                Caption = 'General';
                Image = Report;
                action(Action1900518506)
                {
                    RunObject = report "Vendor - List";
                    Caption = 'Vendor - List';
                    ToolTip = 'View various kinds of basic information for vendors, such as vendor posting group, discount and payment information, priority level and the vendor''s default currency, and the vendor''s current balance (in LCY). The report can be used, for example, to maintain the information in the Vendor table.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906328906)
                {
                    RunObject = report "Vendor Register";
                    Caption = 'Vendor Register';
                    ToolTip = 'View vendor ledger entries that have been posted in connection with a general ledger register. The entries are divided into, and sorted according to, G/L registers. By using a filter, you can select exactly the entries in the registers that you need to see. The report can be used to document the contents of the various registers for internal or external audits.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906643406)
                {
                    RunObject = report "Vendor Item Catalog";
                    Caption = 'Vendor Item Catalog';
                    ToolTip = 'View a list of the items that your vendors supply.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Action1905916106)
                {
                    RunObject = report "Vendor - Labels";
                    Caption = 'Vendor - Labels';
                    ToolTip = 'View mailing labels with the vendors'' names and addresses.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1900497106)
                {
                    RunObject = report "Vendor - Top 10 List";
                    Caption = 'Vendor - Top 10 List';
                    ToolTip = 'View a list of the vendors from whom you purchase the most or to whom you owe the most.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
            }
            group(Action5)
            {
                Caption = 'Orders';
                Image = Report;
                action(Action1906294906)
                {
                    RunObject = report "Vendor - Order Summary";
                    Caption = 'Vendor - Order Summary';
                    ToolTip = 'View the order detail (the quantity not yet received) for each vendor in three periods of 30 days each, starting from a selected date. There are also columns with orders before and after the three periods and a column with the total order detail for each vendor. The report can be used to analyze a company''s expected purchase volume.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1904076306)
                {
                    RunObject = report "Vendor - Order Detail";
                    Caption = 'Vendor - Order Detail';
                    ToolTip = 'View a list of items that have been ordered, but not yet received, from each vendor. The order amounts are totaled for each vendor and for the entire list. The report can be used, for example, to obtain an overview of purchases over the short term or to analyze possible receipt problems.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
            group(Action7)
            {
                Caption = 'Purchase';
                Image = Purchase;
                action(Action1907303206)
                {
                    RunObject = report "Vendor - Purchase List";
                    Caption = 'Vendor - Purchase List';
                    ToolTip = 'View a list of vendor purchases for a selected period.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1904498706)
                {
                    RunObject = report "Vendor/Item Purchases";
                    Caption = 'Vendor/Item Purchases';
                    ToolTip = 'View a list of item entries for each vendor in a selected period.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1905448306)
                {
                    RunObject = report "Purchase Statistics";
                    Caption = 'Purchase Statistics';
                    ToolTip = 'View a list of amounts for purchases, invoice discount and payment discount in $ for each vendor.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
            group(Action9)
            {
                Caption = 'Financial Management';
                Image = Report;
                action(Action1905766406)
                {
                    RunObject = report "Payments on Hold";
                    Caption = 'Payments on Hold';
                    ToolTip = 'View a list of all vendor ledger entries on which the On Hold field is marked.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Action1905685906)
                {
                    RunObject = report "Vendor - Summary Aging";
                    Caption = 'Vendor - Summary Aging';
                    ToolTip = 'View, print, or save a summary of the payables owed to each vendor, divided into three time periods.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1905388206)
                {
                    RunObject = report "Aged Accounts Payable";
                    Caption = 'Aged Accounts Payable';
                    ToolTip = 'View a list of aged remaining balances for each vendor.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1904504206)
                {
                    RunObject = report "Vendor - Balance to Date";
                    Caption = 'Vendor - Balance to Date';
                    ToolTip = 'View, print, or save a detail balance to date for selected vendors.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906387606)
                {
                    RunObject = report "Vendor - Trial Balance";
                    Caption = 'Vendor - Trial Balance';
                    ToolTip = 'View the beginning and ending balance for vendors with entries within a specified period. The report can be used to verify that the balance for a vendor posting group is equal to the balance on the corresponding general ledger account on a certain date.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Action1900639206)
                {
                    RunObject = report "Vendor - Detail Trial Balance";
                    Caption = 'Vendor - Detail Trial Balance';
                    ToolTip = 'View a detail trial balance for selected vendors.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ReadSoftOCRMasterDataSync: Codeunit "ReadSoft OCR Master Data Sync";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        PowerBIVisible: Boolean;
        ResyncVisible: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;

    procedure GetSelectionFilter(): Text
    var
        Vend: Record Vendor;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Vend);
        EXIT(SelectionFilterManagement.GetSelectionFilterForVendor(Vend));
    end;

    procedure SetSelection(var Vend: Record Vendor)
    begin
        CurrPage.SETSELECTIONFILTER(Vend);
    end;

    local procedure SetVendorNoVisibilityOnFactBoxes()
    begin
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorDetailsFactBox.PAGE.SetVendorNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorHistBuyFromFactBox.PAGE.SetVendorNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorHistPayToFactBox.PAGE.SetVendorNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.VendorStatisticsFactBox.PAGE.SetVendorNoVisibility(FALSE);
    end;

    trigger OnInit()
    begin
        SetVendorNoVisibilityOnFactBoxes;
        CurrPage."Power BI Embedded Report Part".PAGE.SetPageContext(CurrPage.OBJECTID(FALSE));
    end;

    trigger OnOpenPage()
    var
        // BC29: Table 'Social Listening Setup' is missing
        // SocialListeningSetup: Record "Social Listening Setup";
    begin
        SETFILTER("Date Filter",'..%1',WORKDATE);
        // BC29: Social Listening was removed. WITH SocialListeningSetup DO SocialListeningSetupVisible := GET AND "Show on Customers" AND "Accept License Agreement" AND ("Solution ID" <> '');
        ResyncVisible := ReadSoftOCRMasterDataSync.IsSyncEnabled;
    end;

    trigger OnAfterGetCurrRecord()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetVendFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);

        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);

        // Contextual Power BI FactBox: send data to filter the report in the FactBox
        CurrPage."Power BI Embedded Report Part".PAGE.SetCurrentListSelection("No.");
    end;
}
