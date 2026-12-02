page 65041 "Funding Agency List"
{
    Editable = false;
    Caption = 'Funding Agencies';
    ApplicationArea = Basic, Suite, Service;
    SourceTable = Customer;
    SourceTableView = where("Funding Class" = const(Grant));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Funding Agency Card";
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Approve,New Document,Request Approval,Customer';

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
                    ToolTip = 'Specifies the customer''s name. This name will appear on all sales documents for the customer. You can enter a maximum of 50 characters, both numbers and letters.';
                    ApplicationArea = All;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ToolTip = 'Specifies the code of the responsibility center, such as a distribution hub, that is associated with the involved user, company, customer, or vendor.';
                    ApplicationArea = Basic, Suite;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies from which location sales to this customer will be processed by default.';
                    ApplicationArea = Location;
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
                    ToolTip = 'Specifies the customer''s telephone number.';
                    ApplicationArea = Basic, Suite;
                }
                field("IC Partner Code"; "IC Partner Code")
                {
                    ToolTip = 'Specifies the customer''s intercompany partner code.';
                    ApplicationArea = Intercompany;
                    Visible = false;
                }
                field(Contact; Contact)
                {
                    ToolTip = 'Specifies the name of the person you regularly contact when you do business with this customer.';
                    ApplicationArea = Basic, Suite;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies a code for the salesperson who normally handles this customer''s account.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                    ToolTip = 'Specifies the customer''s market type to link business transactions to.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the customer''s trade type to link transactions made for this customer with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved customer or vendor to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    ToolTip = 'Specifies the customer price group code, which you can use to set up special sales prices in the Sales Prices window.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Customer Disc. Group"; "Customer Disc. Group")
                {
                    ToolTip = 'Specifies the customer discount group code, which you can use as a criterion to set up special discounts in the Sales Line Discounts window.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Reminder Terms Code"; "Reminder Terms Code")
                {
                    ToolTip = 'Specifies how reminders about late payments are handled for this customer.';
                    ApplicationArea = Suite;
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
                    ToolTip = 'Specifies the default currency for the customer.';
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
                field("Credit Limit (LCY)"; "Credit Limit (LCY)")
                {
                    ToolTip = 'Specifies the maximum amount you allow the customer to exceed the payment balance before warnings are issued.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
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
                    ToolTip = 'Specifies when the customer card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Application Method"; "Application Method")
                {
                    ToolTip = 'Specifies how to apply payments to entries for this customer.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Combine Shipments"; "Combine Shipments")
                {
                    ToolTip = 'Specifies if several orders delivered to the customer can appear on the same sales invoice.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Reserve; Reserve)
                {
                    ToolTip = 'Specifies whether items will never, automatically (Always), or optionally be reserved for this customer. Optional means that you must manually reserve items for this customer.';
                    ApplicationArea = Reservation;
                    Visible = false;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    ToolTip = 'Specifies if the customer accepts partial shipment of orders.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Base Calendar Code"; "Base Calendar Code")
                {
                    ToolTip = 'Specifies a customizable calendar for shipment planning that holds the customer''s working days and holidays.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Balance (LCY)"; "Balance (LCY)")
                {
                    ToolTip = 'Specifies the payment amount that the customer owes for completed sales. This value is also known as the customer''s balance.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenCustomerLedgerEntries(FALSE);
                    end;
                }
                field("Balance Due (LCY)"; "Balance Due (LCY)")
                {
                    ToolTip = 'Specifies payments from the customer that are overdue per today''s date.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenCustomerLedgerEntries(TRUE);
                    end;
                }
                field("Sales (LCY)"; "Sales (LCY)")
                {
                    ToolTip = 'Specifies the total net amount of sales to the customer in LCY.';
                    ApplicationArea = Basic, Suite;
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
            part(Control99; "CRM Statistics FactBox")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = All;
                Visible = CRMIsCoupledToRecord;
            }
            // BC29: Page 'Social Listening FactBox' is missing
            // part(Control35; "Social Listening FactBox")
            // {
                // SubPageLink = "Source Type" = const(Customer), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningVisible;
            // }
            // BC29: Page 'Social Listening Setup FactBox' is missing
            // part(Control33; "Social Listening Setup FactBox")
            // {
                // SubPageLink = "Source Type" = const(Customer), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningSetupVisible;
                // UpdatePropagation = Both;
            // }
            part(SalesHistSelltoFactBox; "Sales Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
            part(SalesHistBilltoFactBox; "Sales Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = All;
                Visible = false;
            }
            part(CustomerStatisticsFactBox; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
            part(CustomerDetailsFactBox; "Customer Details FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control1907829707; "Service Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control1902613707; "Service Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            systempart(Control1900383207; Links)
            {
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
            group(Action16)
            {
                Caption = '&Customer';
                Image = Customer;
                action(Action20)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Customer), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action9)
            {
                Caption = 'History';
                Image = History;
                action(CustomerLedgerEntries)
                {
                    RunObject = page "Customer Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Customer No.") order(descending);
                    RunPageLink = "Customer No." = field("No.");
                    Image = CustomerLedger;
                }
                action(Action18)
                {
                    RunObject = page "Customer Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
            }
        }
        area(Processing)
        {
            group(Action104)
            {
                Caption = 'History';
                Image = History;
                action(CustomerLedgerEntriesHistory)
                {
                    RunObject = page "Customer Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Customer No.");
                    RunPageLink = "Customer No." = field("No.");
                    Image = CustomerLedger;
                    Scope = Repeater;
                }
            }
            group(Action55)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Suite;
                    Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckCustomerApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendCustomerForApproval(Rec);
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
                        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
                    begin
                        ApprovalsMgmt.OnCancelCustomerApprovalRequest(Rec);
                        WorkflowWebhookManagement.FindAndCancel(RECORDID);
                    end;
                }
            }
            group(Action105)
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
                        IF PowerBIVisible THEN
                          PowerBIVisible := FALSE
                        ELSE
                          PowerBIVisible := TRUE;
                        // save visibility value into the table
                        PowerBIVisible := NOT PowerBIVisible;
                    end;
                }
            }
        }
        area(Reporting)
        {
            group(Reports)
            {
                Caption = 'Reports';
                group(FinanceReports)
                {
                    Caption = 'Finance Reports';
                    Image = Report;
                    action(Action90)
                    {
                        RunObject = codeunit "Customer Layout - Statement";
                        Caption = 'Statement';
                        ToolTip = 'View a list of a customer''s transactions for a selected period, for example, to send to the customer at the close of an accounting period. You can choose to have all overdue balances displayed regardless of the period specified, or you can choose to include an aging band.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ReportCustomerBalanceToDate)
                    {
                        RunObject = report "Customer - Balance to Date";
                        Caption = 'Customer - Balance to Date';
                        ToolTip = 'View a list with customers'' payment history up until a certain date. You can use the report to extract your total sales income at the close of an accounting period or fiscal year.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ReportCustomerTrialBalance)
                    {
                        RunObject = report "Customer - Trial Balance";
                        Caption = 'Customer - Trial Balance';
                        ToolTip = 'View the beginning and ending balance for customers with entries within a specified period. The report can be used to verify that the balance for a customer posting group is equal to the balance on the corresponding general ledger account on a certain date.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                    action(ReportCustomerDetailTrial)
                    {
                        RunObject = report "Customer - Detail Trial Bal.";
                        Caption = 'Customer - Detail Trial Bal.';
                        ToolTip = 'View the balance for customers with balances on a specified date. The report can be used at the close of an accounting period, for example, or for an audit.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ReportCustomerSummaryAging)
                    {
                        RunObject = report "Customer - Summary Aging";
                        Caption = 'Customer - Summary Aging';
                        ToolTip = 'View, print, or save a summary of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                    action(ReportCustomerDetailedAging)
                    {
                        RunObject = report "Customer Detailed Aging";
                        Caption = 'Customer - Detailed Aging';
                        ToolTip = 'View, print, or save a detailed list of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                    action(ReportAgedAccountsReceivable)
                    {
                        RunObject = report "Aged Accounts Receivable";
                        Caption = 'Aged Accounts Receivable';
                        ToolTip = 'View an overview of when customer payments are due or overdue, divided into four periods. You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ReportCustomerPaymentReceipt)
                    {
                        RunObject = report "Customer - Payment Receipt";
                        Caption = 'Customer - Payment Receipt';
                        ToolTip = 'View a document showing which customer ledger entries that a payment has been applied to. This report can be used as a payment receipt that you send to the customer.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                }
            }
            group(Action7)
            {
                Caption = 'Finance';
                Image = Report;
                action(Action1906871306)
                {
                    RunObject = report "Customer - Detail Trial Bal.";
                    Caption = 'Customer - Detail Trial Bal.';
                    ToolTip = 'View the balance for customers with balances on a specified date. The report can be used at the close of an accounting period, for example, or for an audit.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1907944606)
                {
                    RunObject = report "Customer - Summary Aging";
                    Caption = 'Customer - Summary Aging';
                    ToolTip = 'View, print, or save a summary of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Action1906813206)
                {
                    RunObject = report "Customer Detailed Aging";
                    Caption = 'Customer Detailed Aging';
                    ToolTip = 'View a detailed list of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Statement)
                {
                    RunObject = codeunit "Customer Layout - Statement";
                    Caption = 'Statement';
                    ToolTip = 'View a list of a customer''s transactions for a selected period, for example, to send to the customer at the close of an accounting period. You can choose to have all overdue balances displayed regardless of the period specified, or you can choose to include an aging band.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1903839806)
                {
                    RunObject = report Reminder;
                    Caption = 'Reminder';
                    ToolTip = 'Create a new reminder for the customer.';
                    ApplicationArea = Basic, Suite;
                    Image = Reminder;
                }
                action(Action1900711606)
                {
                    RunObject = report "Aged Accounts Receivable";
                    Caption = 'Aged Accounts Receivable';
                    ToolTip = 'View an overview of when customer payments are due or overdue, divided into four periods. You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1902299006)
                {
                    RunObject = report "Customer - Balance to Date";
                    Caption = 'Customer - Balance to Date';
                    ToolTip = 'View a list with customers'' payment history up until a certain date. You can use the report to extract your total sales income at the close of an accounting period or fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1906359306)
                {
                    RunObject = report "Customer - Trial Balance";
                    Caption = 'Customer - Trial Balance';
                    ToolTip = 'View the beginning and ending balance for customers with entries within a specified period. The report can be used to verify that the balance for a customer posting group is equal to the balance on the corresponding general ledger account on a certain date.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1904039606)
                {
                    RunObject = report "Customer - Payment Receipt";
                    Caption = 'Customer - Payment Receipt';
                    ToolTip = 'View a document showing which customer ledger entries that a payment has been applied to. This report can be used as a payment receipt that you send to the customer.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        // BC29: Codeunit 'Set Power BI User Config' is missing
        // SetPowerBIUserConfig: Codeunit "Set Power BI User Config";
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        EnabledApprovalWorkflowsExist: Boolean;
        PowerBIVisible: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        EventFilter: Text;
        CaptionTxt: Text;

    procedure GetSelectionFilter(): Text
    var
        Cust: Record Customer;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
        EXIT(SelectionFilterManagement.GetSelectionFilterForCustomer(Cust));
    end;

    procedure SetSelection(var Cust: Record Customer)
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetCustFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    local procedure SetCustomerNoVisibilityOnFactBoxes()
    begin
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.SalesHistSelltoFactBox.PAGE.SetCustomerNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.SalesHistBilltoFactBox.PAGE.SetCustomerNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.CustomerDetailsFactBox.PAGE.SetCustomerNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.CustomerStatisticsFactBox.PAGE.SetCustomerNoVisibility(FALSE);
    end;

    local procedure SetWorkflowManagementEnabledState()
    var
        WorkflowManagement: Codeunit "Workflow Management";
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        EventFilter := WorkflowEventHandling.RunWorkflowOnSendCustomerForApprovalCode + '|' +
          WorkflowEventHandling.RunWorkflowOnCustomerChangedCode;

        EnabledApprovalWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::Customer,EventFilter);
    end;

    [IntegrationEvent(false, false)]
    procedure SetCaption(var InText: Text)
    begin
    end;

    trigger OnInit()
    begin
        SetCustomerNoVisibilityOnFactBoxes;

        CaptionTxt := CurrPage.CAPTION;
        SetCaption(CaptionTxt);
        CurrPage.CAPTION(CaptionTxt);
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;

        SetWorkflowManagementEnabledState;
        SETFILTER("Date Filter",'..%1',WORKDATE);

        // Contextual Power BI FactBox: filtering available reports, setting context, loading Power BI related user settings
        CurrPage."Power BI Embedded Report Part".PAGE.SetPageContext(CurrPage.OBJECTID(FALSE));
        // BC29: the Power BI part manages its own user configuration.
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
    begin
        SetSocialListeningFactboxVisibility;

        CRMIsCoupledToRecord :=
          CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID) AND CRMIntegrationEnabled;
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);

        // Contextual Power BI FactBox: send data to filter the report in the FactBox
        //CurrPage."Power BI Embedded Report Part".PAGE.SetCurrentListSelection("No.",FALSE);

        SetWorkflowManagementEnabledState;
    end;
}
