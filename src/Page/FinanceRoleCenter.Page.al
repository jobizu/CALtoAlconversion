page 65137 "Finance Role Center"
{
    Caption = 'Accountant';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control76; "Headline RC Accountant")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control99; "Finance Performance")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control130; "Account Manager Activities")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control1902304208; "Accountant Activities")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control87; "Grant Activities")
            {
                AccessByPermission = tabledata "Activities Cue" = I;
                ApplicationArea = Basic, Suite;
            }
            part(Control1907692008; "My Accounts")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control122; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control103; "Trailing Sales Orders Chart")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control106; "My Job Queue")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control9; "Help And Chart Wrapper")
            {
                // BC29: 'Table System.Environment.Configuration."Guided Experience Item"' is inaccessible due to its protection level
                // AccessByPermission = tabledata "Guided Experience Item" = R;
                ToolTip = 'Specifies the view of your business assistance';
                ApplicationArea = Basic, Suite;
            }
            part(Control100; "Cash Flow Forecast Chart")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control108; "Report Inbox Part")
            {
                AccessByPermission = tabledata "Report Inbox" = IMD;
                ApplicationArea = Basic, Suite;
            }
            part(Control123; "Team Member Activities")
            {
                ApplicationArea = Suite;
            }
            systempart(Control1901377608; MyNotes)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            group(Action111)
            {
                Caption = 'G/L Reports';
                action(Action32)
                {
                    RunObject = report "Trial Balance";
                    Caption = '&G/L Trial Balance';
                    ToolTip = 'View, print, or send a report that shows the balances for the general ledger accounts, including the debits and credits. You can use this report to ensure accurate accounting practices.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action33)
                {
                    RunObject = report "Bank Acc. - Detail Trial Bal.";
                    Caption = '&Bank Detail Trial Balance';
                    ToolTip = 'View, print, or send a report that shows a detailed trial balance for selected bank accounts. You can use the report at the close of an accounting period or fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action34)
                {
                    RunObject = report "Account Schedule";
                    Caption = '&Account Schedule';
                    ToolTip = 'Open an account schedule to analyze figures in general ledger accounts or to compare general ledger entries with general ledger budget entries.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action35)
                {
                    RunObject = report Budget;
                    Caption = 'Bu&dget';
                    ToolTip = 'View or edit estimated amounts for a range of accounting periods.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action36)
                {
                    RunObject = report "Trial Balance/Budget";
                    Caption = 'Trial Bala&nce/Budget';
                    ToolTip = 'View a trial balance in comparison to a budget. You can choose to see a trial balance for selected dimensions. You can use the report at the close of an accounting period or fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action37)
                {
                    RunObject = report "Trial Balance by Period";
                    Caption = 'Trial Balance by &Period';
                    ToolTip = 'Show the opening balance by general ledger account, the movements in the selected period of month, quarter, or year, and the resulting closing balance.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action46)
                {
                    RunObject = report "Fiscal Year Balance";
                    Caption = '&Fiscal Year Balance';
                    ToolTip = 'View, print, or send a report that shows balance sheet movements for selected periods. The report shows the closing balance by the end of the previous fiscal year for the selected ledger accounts. It also shows the fiscal year until this date, the fiscal year by the end of the selected period, and the balance by the end of the selected period, excluding the closing entries. The report can be used at the close of an accounting period or fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action47)
                {
                    RunObject = report "Balance Comp. - Prev. Year";
                    Caption = 'Balance Comp. - Prev. Y&ear';
                    ToolTip = 'View a report that shows your company''s assets, liabilities, and equity compared to the previous year.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action48)
                {
                    RunObject = report "Closing Trial Balance";
                    Caption = '&Closing Trial Balance';
                    ToolTip = 'View, print, or send a report that shows this year''s and last year''s figures as an ordinary trial balance. The closing of the income statement accounts is posted at the end of a fiscal year. The report can be used in connection with closing a fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action153)
                {
                    RunObject = report "Dimensions - Total";
                    Caption = 'Dimensions - Total';
                    ToolTip = 'View how dimensions or dimension sets are used on entries based on total amounts over a specified period and for a specified analysis view.';
                    ApplicationArea = Dimensions;
                    Image = Report;
                }
            }
            group(Action49)
            {
                Caption = 'Cash Flow';
                action(Action104)
                {
                    RunObject = report "Cash Flow Date List";
                    Caption = 'Cash Flow Date List';
                    ToolTip = 'View forecast entries for a period of time that you specify. The registered cash flow forecast entries are organized by source types, such as receivables, sales orders, payables, and purchase orders. You specify the number of periods and their length.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
            group(Action115)
            {
                Caption = 'Customers and Vendors';
                action(Action50)
                {
                    RunObject = report "Aged Accounts Receivable";
                    Caption = 'Aged Accounts &Receivable';
                    ToolTip = 'View an overview of when your receivables from customers are due or overdue (divided into four periods). You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action51)
                {
                    RunObject = report "Aged Accounts Payable";
                    Caption = 'Aged Accounts Pa&yable';
                    ToolTip = 'View an overview of when your payables to vendors are due or overdue (divided into four periods). You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action52)
                {
                    RunObject = report "Reconcile Cust. and Vend. Accs";
                    Caption = 'Reconcile Cus&t. and Vend. Accs';
                    ToolTip = 'View if a certain general ledger account reconciles the balance on a certain date for the corresponding posting group. The report shows the accounts that are included in the reconciliation with the general ledger balance and the customer or the vendor ledger balance for each account and shows any differences between the general ledger balance and the customer or vendor ledger balance.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
            group(Action53)
            {
                Caption = 'VAT Reports';
                action(Action54)
                {
                    RunObject = report "VAT Registration No. Check";
                    Caption = '&VAT Registration No. Check';
                    ToolTip = 'Use an EU VAT number validation service to validated the VAT number of a business partner.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action55)
                {
                    RunObject = report "VAT Exceptions";
                    Caption = 'VAT E&xceptions';
                    ToolTip = 'View the VAT entries that were posted and placed in a general ledger register in connection with a VAT difference. The report is used to document adjustments made to VAT amounts that were calculated for use in internal or external auditing.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action56)
                {
                    RunObject = report "VAT Statement";
                    Caption = 'VAT &Statement';
                    ToolTip = 'View a statement of posted VAT and calculate the duty liable to the customs authorities for the selected period.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action57)
                {
                    RunObject = report "VAT- VIES Declaration Tax Auth";
                    Caption = 'VAT - VIES Declaration Tax Aut&h';
                    ToolTip = 'View information to the customs and tax authorities for sales to other EU countries/regions. If the information must be printed to a file, you can use the VAT- VIES Declaration Disk report.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action58)
                {
                    RunObject = report "VAT- VIES Declaration Disk";
                    Caption = 'VAT - VIES Declaration Dis&k';
                    ToolTip = 'Report your sales to other EU countries or regions to the customs and tax authorities. If the information must be printed out on a printer, you can use the VAT- VIES Declaration Tax Auth report. The information is shown in the same format as in the declaration list from the customs and tax authorities.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action59)
                {
                    RunObject = report "EC Sales List";
                    Caption = 'EC Sales &List';
                    ToolTip = 'Calculate VAT amounts from sales, and submit the amounts to a tax authority.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
            }
            group(Action60)
            {
                Caption = 'Intrastat';
                // BC29: Report 'Intrastat - Checklist' is missing
                // action(Action61)
                // {
                    // RunObject = report "Intrastat - Checklist";
                    // Caption = '&Intrastat - Checklist';
                    // ToolTip = 'View a checklist that you can use to find possible errors before printing and also as documentation for what is printed. You can use the report to check the Intrastat journal before you use the Intrastat - Make Disk Tax Auth batch job.';
                    // ApplicationArea = Basic, Suite;
                    // Image = Report;
                // }
                // BC29: Report 'Intrastat - Form' is missing
                // action(Action62)
                // {
                    // RunObject = report "Intrastat - Form";
                    // Caption = 'Intrastat - For&m';
                    // ToolTip = 'View all the information that must be transferred to the printed Intrastat form.';
                    // ApplicationArea = Basic, Suite;
                    // Image = Report;
                // }
            }
            group(Action4)
            {
                Caption = 'Cost Accounting';
                action(Action7)
                {
                    RunObject = report "Cost Acctg. Statement";
                    Caption = 'Cost Accounting P/L Statement';
                    ToolTip = 'View the credit and debit balances per cost type, together with the chart of cost types.';
                    ApplicationArea = CostAccounting;
                    Image = Report;
                }
                action(Action15)
                {
                    RunObject = report "Cost Acctg. Stmt. per Period";
                    Caption = 'CA P/L Statement per Period';
                    ToolTip = 'View profit and loss for cost types over two periods with the comparison as a percentage.';
                    ApplicationArea = CostAccounting;
                    Image = Report;
                }
                action(Action21)
                {
                    RunObject = report "Cost Acctg. Statement/Budget";
                    Caption = 'CA P/L Statement with Budget';
                    ToolTip = 'View a comparison of the balance to the budget figures and calculates the variance and the percent variance in the current accounting period, the accumulated accounting period, and the fiscal year.';
                    ApplicationArea = CostAccounting;
                    Image = Report;
                }
                action(Action42)
                {
                    RunObject = report "Cost Acctg. Analysis";
                    Caption = 'Cost Accounting Analysis';
                    ToolTip = 'View balances per cost type with columns for seven fields for cost centers and cost objects. It is used as the cost distribution sheet in Cost accounting. The structure of the lines is based on the chart of cost types. You define up to seven cost centers and cost objects that appear as columns in the report.';
                    ApplicationArea = CostAccounting;
                    Image = Report;
                }
            }
        }
        area(Embedding)
        {
            action(Action2)
            {
                RunObject = page "Chart of Accounts";
                Caption = 'Chart of Accounts';
                ToolTip = 'Open the chart of accounts.';
                ApplicationArea = Basic, Suite;
            }
            action(Action195)
            {
                RunObject = page "Bank Account List";
                Caption = 'Bank Accounts';
                ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
                ApplicationArea = Basic, Suite;
                Image = BankAccount;
            }
            action(Customers)
            {
                RunObject = page "Customer List";
                Caption = 'Customers';
                ToolTip = 'View or edit detailed information for the customers that you trade with. From each customer card, you can open related information, such as sales statistics and ongoing orders, and you can define special prices and line discounts that you grant if certain conditions are met.';
                ApplicationArea = Basic, Suite;
                Image = Customer;
            }
            action(Vendors)
            {
                RunObject = page "Vendor List";
                Caption = 'Vendors';
                ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
                ApplicationArea = Basic, Suite;
                Image = Vendor;
            }
            action(VendorsBalance)
            {
                RunObject = page "Vendor List";
                Caption = 'Balance';
                ToolTip = 'View a summary of the bank account balance in different periods.';
                ApplicationArea = Basic, Suite;
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                Image = Balance;
            }
            action(Action6)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Purchase Orders';
                ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                ApplicationArea = Basic, Suite;
            }
            action(CustomersBalance)
            {
                RunObject = page "Customer List";
                Caption = 'Balance';
                ToolTip = 'View a summary of the bank account balance in different periods.';
                ApplicationArea = Basic, Suite;
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                Image = Balance;
            }
            action(Action119)
            {
                RunObject = page "Incoming Documents";
                Caption = 'Incoming Documents';
                ToolTip = 'Handle incoming documents, such as vendor invoices in PDF or as image files, that you can manually or automatically convert to document records, such as purchase invoices. The external files that represent incoming documents can be attached at any process stage, including to posted documents and to the resulting vendor, customer, and general ledger entries.';
                ApplicationArea = Basic, Suite;
                Image = Documents;
            }
            action(Action203)
            {
                RunObject = page "Purchase Invoices";
                Caption = 'Purchase Invoices';
                ToolTip = 'Create purchase invoices to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase invoices dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase invoices can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                ApplicationArea = Basic, Suite;
                Image = Invoice;
            }
            action(Action143)
            {
                RunObject = page "EC Sales List Reports";
                Caption = 'EC Sales List';
                ToolTip = 'Calculate VAT amounts from sales, and submit the amounts to a tax authority.';
                ApplicationArea = Basic, Suite;
            }
            action(Action145)
            {
                RunObject = page "VAT Report List";
                Caption = 'VAT Returns';
                ToolTip = 'Prepare the VAT Return report so you can submit VAT amounts to a tax authority.';
                ApplicationArea = Basic, Suite;
            }
            action(Action198)
            {
                RunObject = page "G/L Budget Names";
                Caption = 'Budgets';
                ToolTip = 'View or edit estimated amounts for a range of accounting periods.';
                ApplicationArea = Basic, Suite;
            }
            action(Action199)
            {
                RunObject = page "VAT Statement Names";
                Caption = 'VAT Statements';
                ToolTip = 'View a statement of posted VAT amounts, calculate your VAT settlement amount for a certain period, such as a quarter, and prepare to send the settlement to the tax authorities.';
                ApplicationArea = Basic, Suite;
                Image = VATStatement;
            }
            // BC29: Page 'Intrastat Jnl. Batches' is missing
            // action(Intrastat)
            // {
                // RunObject = page "Intrastat Jnl. Batches";
                // Caption = 'Intrastat';
                // ToolTip = 'Report your trade with other EU countries/regions for Intrastat reporting.';
                // ApplicationArea = Basic, Suite;
            // }
        }
        area(Sections)
        {
            group(Action172)
            {
                Caption = 'Finance';
                ToolTip = 'Collect and make payments, prepare statements, and reconcile bank accounts.';
                Image = Journals;
                action(Action179)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'General Journals';
                    ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(General), Recurring = const(false));
                    Image = Journal;
                }
                action(Action180)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Recurring General Journals';
                    ToolTip = 'Define how to post transactions that recur with few or no changes to general ledger, bank, customer, vendor, or fixed asset accounts';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(General), Recurring = const(true));
                }
                action(Action170)
                {
                    RunObject = page "Chart of Accounts";
                    Caption = 'Chart of Accounts';
                    ToolTip = 'View or organize the general ledger accounts that store your financial data. All values from business transactions or internal adjustments end up in designated G/L accounts. Business Central includes a standard chart of accounts that is ready to support businesses in your country, but you can change the default accounts and add new ones.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action169)
                {
                    RunObject = page "G/L Account Categories";
                    Caption = 'G/L Account Categories';
                    ToolTip = 'Personalize the structure of your financial statements by mapping general ledger accounts to account categories. You can create category groups by indenting subcategories under them. Each grouping shows a total balance. When you choose the Generate Account Schedules action, the account schedules for the underlying financial reports are updated. The next time you run one of these reports, such as the balance statement, new totals and subentries are added, based on your changes.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action162)
                {
                    RunObject = page Currencies;
                    Caption = 'Currencies';
                    ToolTip = 'View the different currencies that you trade in or update the exchange rates by getting the latest rates from an external service provider.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Currency;
                    PromotedCategory = Process;
                }
                action(Action14)
                {
                    RunObject = page "VAT Statement Names";
                    Caption = 'VAT Statements';
                    ToolTip = 'View a statement of posted VAT amounts, calculate your VAT settlement amount for a certain period, such as a quarter, and prepare to send the settlement to the tax authorities.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                // BC29: Page 'Intrastat Jnl. Batches' is missing
                // action(Action12)
                // {
                    // RunObject = page "Intrastat Jnl. Batches";
                    // Caption = 'Intrastat Journals';
                    // ToolTip = 'Summarize the value of your purchases and sales with business partners in the EU for statistical purposes and prepare to send it to the relevant authority.';
                    // ApplicationArea = Basic, Suite;
                    // Promoted = true;
                    // PromotedCategory = Process;
                // }
                action(Action43)
                {
                    RunObject = page "Analysis View List";
                    Caption = 'Analysis Views';
                    ToolTip = 'Analyze amounts in your general ledger by their dimensions using analysis views that you have set up.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action93)
                {
                    RunObject = page "Account Schedule Names";
                    Caption = 'Account Schedules';
                    ToolTip = 'Get insight into the financial data stored in your chart of accounts. Account schedules analyze figures in G/L accounts, and compare general ledger entries with general ledger budget entries. For example, you can view the general ledger entries as percentages of the budget entries. Account schedules provide the data for core financial statements and views, such as the Cash Flow chart.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action166)
                {
                    RunObject = page "Deferral Template List";
                    Caption = 'Deferrals';
                    ToolTip = 'Distribute revenues or expenses to the relevant accounting periods instead of the date of posting the transaction. Set up a deferral template for the resource, item, or G/L account that the revenue or expense will be posted for. When you post the related sales or purchase document, the revenue or expense is deferred to the involved accounting periods, according to a deferral schedule that is governed by settings in the deferral template and the posting date.';
                    ApplicationArea = Suite;
                }
                action(Action44)
                {
                    RunObject = page Dimensions;
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Dimensions;
                    PromotedCategory = Process;
                }
                action(Action168)
                {
                    RunObject = page "IC Partner List";
                    Caption = 'Partners';
                    ToolTip = 'Set up each company or department within the group of companies as an intercompany partner of type Vendor or Customer. Intercompany partners can then be inserted on regular sales and purchase documents or journal lines that are exchanged through the intercompany inbox/outbox system and posted to agreed accounts in an intercompany chart of accounts.';
                    ApplicationArea = Intercompany;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action171)
                {
                    RunObject = page "IC Chart of Accounts";
                    Caption = 'Chart of Accounts';
                    ToolTip = 'Manage intercompany transactions within your group of companies in an aligned chart of accounts that uses the same account numbers and settings. In the setup phase, the parent company of the group can create a simplified version of their own chart of accounts and exports it to an XML file that each subsidiary can quickly implement.';
                    ApplicationArea = Intercompany;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action173)
                {
                    RunObject = page "IC Dimensions";
                    Caption = 'Dimensions';
                    ToolTip = 'Enable companies within a group to exchange transactions with dimensions and to perform financial analysis by dimensions across the group. The parent company of the group can create a simplified version of their own set of dimensions and export them to an XML file that each subsidiary can import into the intercompany Dimensions window and then map them to their own dimensions.';
                    ApplicationArea = Intercompany;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action38)
                {
                    RunObject = page Currencies;
                    Caption = 'Currencies';
                    ToolTip = 'View the different currencies that you trade in or update the exchange rates by getting the latest rates from an external service provider.';
                    ApplicationArea = Suite;
                    Image = Currency;
                }
                action(Action40)
                {
                    RunObject = page "Accounting Periods";
                    Caption = 'Accounting Periods';
                    ToolTip = 'Set up the number of accounting periods, such as 12 monthly periods, within the fiscal year and specify which period is the start of the new fiscal year.';
                    ApplicationArea = Basic, Suite;
                    Image = AccountingPeriods;
                }
                action(Action41)
                {
                    RunObject = page "No. Series";
                    Caption = 'Number Series';
                    ToolTip = 'View or edit the number series that are used to organize transactions';
                    ApplicationArea = Basic, Suite;
                }
                action(Action116)
                {
                    RunObject = page "G/L Account Categories";
                    Caption = 'G/L Account Categories';
                    ToolTip = 'Personalize the structure of your financial statements by mapping general ledger accounts to account categories. You can create category groups by indenting subcategories under them. Each grouping shows a total balance. When you choose the Generate Account Schedules action, the account schedules for the underlying financial reports are updated. The next time you run one of these reports, such as the balance statement, new totals and subentries are added, based on your changes.';
                    ApplicationArea = Basic, Suite;
                }
                action(Action45)
                {
                    RunObject = page "Bank Account Posting Groups";
                    Caption = 'Bank Account Posting Groups';
                    ToolTip = 'Set up posting groups, so that payments in and out of each bank account are posted to the specified general ledger account.';
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Action189)
            {
                Caption = 'My Request';
                // TODO: C/AL property not converted: ActionContainerType=HomeItems
                action(Action188)
                {
                    RunObject = page "Imprest Memos";
                    Caption = 'Imprest Memos';
                }
                action("<Page Project Imprest Requisition>")
                {
                    RunObject = page "Imprest Requisitions";
                    Caption = 'My Imprest Requisitions';
                    Image = Quote;
                }
                action(Action186)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'My Store Requisitions';
                    Image = Document;
                }
                action(Action185)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'My Imprest Surrenders';
                    Image = Document;
                }
                action(Action184)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'My Leave Applications';
                    Image = ServiceCode;
                }
                action(Action183)
                {
                    RunObject = page "ICT Helpdesk Request List";
                    Caption = 'ICT Helpdesk Request';
                    Visible = false;
                    Enabled = false;
                    Image = SendTo;
                }
                action(Action182)
                {
                    RunObject = page "Purchase Requisitions List";
                    Caption = 'My Purchase Requisitions';
                    Image = Loaners;
                }
                action("Fleet Requisition List")
                {
                    RunObject = page "Fleet Requisition List";
                }
                action(Action131)
                {
                    RunObject = page "Item List";
                    Caption = 'Items';
                    Image = Item;
                }
            }
            group("My Approved Requests")
            {
                action("My Approved Leave Applications")
                {
                    RunObject = page "My Approved Leave Applications";
                }
                action("Approved Imprest Memos")
                {
                    RunObject = page "Approved Imprest Memos";
                }
                action("Approved Imprest Surrenders")
                {
                    RunObject = page "Approved Imprest Surrenders";
                }
                action("Approved Purchase Requisition")
                {
                    RunObject = page "Approved Purchase Requisition";
                }
            }
            group(Action107)
            {
                Caption = 'Journals';
                ToolTip = 'Post financial transactions.';
                Image = Journals;
                action(GeneralJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'General Journals';
                    ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(General), Recurring = const(false));
                    Promoted = true;
                    Image = Journal;
                    PromotedCategory = Process;
                }
                action("<Action3>")
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Recurring General Journals';
                    ToolTip = 'Define how to post transactions that recur with few or no changes to general ledger, bank, customer, vendor, or fixed asset accounts';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(General), Recurring = const(true));
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(PurchaseJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Purchase Journals';
                    ToolTip = 'Post any purchase-related transaction directly to a vendor, bank, or general ledger account instead of using dedicated documents. You can post all types of financial purchase transactions, including payments, refunds, and finance charge amounts. Note that you cannot post item quantities with a purchase journal.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(Purchases), Recurring = const(false));
                }
                action(SalesJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Sales Journals';
                    ToolTip = 'Post any sales-related transaction directly to a customer, bank, or general ledger account instead of using dedicated documents. You can post all types of financial sales transactions, including payments, refunds, and finance charge amounts. Note that you cannot post item quantities with a sales journal.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(Sales), Recurring = const(false));
                }
                action(ICGeneralJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'IC General Journals';
                    ToolTip = 'Post intercompany transactions. IC general journal lines must contain either an IC partner account or a customer or vendor account that has been assigned an intercompany partner code.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(Intercompany), Recurring = const(false));
                }
                // BC29: Page 'Intrastat Jnl. Batches' is missing
                // action(Action1102601002)
                // {
                    // RunObject = page "Intrastat Jnl. Batches";
                    // Caption = 'Intrastat Journals';
                    // ToolTip = 'Summarize the value of your purchases and sales with business partners in the EU for statistical purposes and prepare to send it to the relevant authority.';
                    // ApplicationArea = Basic, Suite;
                    // Image = Report;
                // }
            }
            group(Action175)
            {
                Caption = 'Cash Management';
                ToolTip = 'Process incoming and outgoing payments. Set up bank accounts and service connections for electronic banking.  ';
                action(CashReceiptJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Cash Receipt Journals';
                    ToolTip = 'Register received payments by manually applying them to the related customer, vendor, or bank ledger entries. Then, post the payments to G/L accounts and thereby close the related ledger entries.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const("Cash Receipts"), Recurring = const(false));
                    Promoted = true;
                    Image = Journals;
                    PromotedCategory = Process;
                }
                action(PaymentJournals)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Payment Journals';
                    ToolTip = 'Register payments to vendors. A payment journal is a type of general journal that is used to post outgoing payment transactions to G/L, bank, customer, vendor, employee, and fixed assets accounts. The Suggest Vendor Payments functions automatically fills the journal with payments that are due. When payments are posted, you can export the payments to a bank file for upload to your bank if your system is set up for electronic banking. You can also issue computer checks from the payment journal.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Template Type" = const(Payments), Recurring = const(false));
                    Promoted = true;
                    Image = Journals;
                    PromotedCategory = Process;
                }
                action(Action164)
                {
                    RunObject = page "Bank Account List";
                    Caption = 'Bank Accounts';
                    ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = BankAccount;
                    PromotedCategory = Process;
                }
                action(Action165)
                {
                    RunObject = page "Direct Debit Collections";
                    Caption = 'Direct Debit Collections';
                    ToolTip = 'Instruct your bank to withdraw payment amounts from your customer''s bank account and transfer them to your company''s account. A direct debit collection holds information about the customer''s bank account, the affected sales invoices, and the customer''s agreement, the so-called direct-debit mandate. From the resulting direct-debit collection entry, you can then export an XML file that you send or upload to your bank for processing.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action163)
                {
                    RunObject = page "Pmt. Reconciliation Journals";
                    Caption = 'Payment Recon. Journals';
                    ToolTip = 'Reconcile unpaid documents automatically with their related bank transactions by importing a bank statement feed or file. In the payment reconciliation journal, incoming or outgoing payments on your bank are automatically, or semi-automatically, applied to their related open customer or vendor ledger entries. Any open bank account ledger entries related to the applied customer or vendor ledger entries will be closed when you choose the Post Payments and Reconcile Bank Account action. This means that the bank account is automatically reconciled for payments that you post with the journal.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = ApplyEntries;
                    PromotedCategory = Process;
                }
                action(Action176)
                {
                    RunObject = page "Bank Account Statement List";
                    Caption = 'Bank Acc. Statements';
                    ToolTip = 'View statements for selected bank accounts. For each bank transaction, the report shows a description, an applied amount, a statement amount, and other information.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = BankAccountStatement;
                    PromotedCategory = Process;
                }
                action(Action120)
                {
                    RunObject = page "Payment Terms";
                    Caption = 'Payment Terms';
                    ToolTip = 'Set up the payment terms that you select from customer cards or sales documents to define when the customer must pay, such as within 14 days.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Payment;
                    PromotedCategory = Process;
                }
                action(Action102)
                {
                    RunObject = page "Cash Flow Forecast List";
                    Caption = 'Cash Flow Forecasts';
                    ToolTip = 'Combine various financial data sources to find out when a cash surplus or deficit might happen or whether you should pay down debt, or borrow to meet upcoming expenses.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action142)
                {
                    RunObject = page "Chart of Cash Flow Accounts";
                    Caption = 'Chart of Cash Flow Accounts';
                    ToolTip = 'View a chart contain a graphical representation of one or more cash flow accounts and one or more cash flow setups for the included general ledger, purchase, sales, services, or fixed assets accounts.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action174)
                {
                    RunObject = page "Cash Flow Manual Revenues";
                    Caption = 'Cash Flow Manual Revenues';
                    ToolTip = 'Record manual revenues, such as rental income, interest from financial assets, or new private capital to be used in cash flow forecasting.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action177)
                {
                    RunObject = page "Cash Flow Manual Expenses";
                    Caption = 'Cash Flow Manual Expenses';
                    ToolTip = 'Record manual expenses, such as salaries, interest on credit, or planned investments to be used in cash flow forecasting.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
            }
            group(Action84)
            {
                Caption = 'Cost Accounting';
                ToolTip = 'Allocate actual and budgeted costs of operations, departments, products, and projects to analyze the profitability of your company.';
                action(Action77)
                {
                    RunObject = page "Chart of Cost Types";
                    Caption = 'Cost Types';
                    ToolTip = 'View the chart of cost types with a structure and functionality that resembles the general ledger chart of accounts. You can transfer the general ledger income statement accounts or create your own chart of cost types.';
                    ApplicationArea = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action75)
                {
                    RunObject = page "Chart of Cost Centers";
                    Caption = 'Cost Centers';
                    ToolTip = 'Manage cost centers, which are departments and profit centers that are responsible for costs and income. Often, there are more cost centers set up in cost accounting than in any dimension that is set up in the general ledger. In the general ledger, usually only the first level cost centers for direct costs and the initial costs are used. In cost accounting, additional cost centers are created for additional allocation levels.';
                    ApplicationArea = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action74)
                {
                    RunObject = page "Chart of Cost Objects";
                    Caption = 'Cost Objects';
                    ToolTip = 'Set up cost objects, which are products, product groups, or services of a company. These are the finished goods of a company that carry the costs. You can link cost centers to departments and cost objects to projects in your company.';
                    ApplicationArea = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action63)
                {
                    RunObject = page "Cost Allocation Sources";
                    Caption = 'Cost Allocations';
                    ToolTip = 'Manage allocation rules to allocate costs and revenues between cost types, cost centers, and cost objects. Each allocation consists of an allocation source and one or more allocation targets. For example, all costs for the cost type Electricity and Heating are an allocation source. You want to allocate the costs to the cost centers Workshop, Production, and Sales, which are three allocation targets.';
                    ApplicationArea = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1)
                {
                    RunObject = page "Cost Budget Names";
                    Caption = 'Cost Budgets';
                    ToolTip = 'Set up cost accounting budgets that are created based on cost types just as a budget for the general ledger is created based on general ledger accounts. A cost budget is created for a certain period of time, for example, a fiscal year. You can create as many cost budgets as needed. You can create a new cost budget manually, or by importing a cost budget, or by copying an existing cost budget as the budget base.';
                    ApplicationArea = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Process;
                }
            }
            group(Action16)
            {
                Caption = 'Fixed Assets';
                ToolTip = 'Manage depreciation and insurance of your fixed assets.';
                Image = FixedAssets;
                action(Action17)
                {
                    RunObject = page "Fixed Asset List";
                    Caption = 'Fixed Assets';
                    ToolTip = 'Manage periodic depreciation of your machinery or machines, keep track of your maintenance costs, manage insurance policies related to fixed assets, and monitor fixed asset statistics.';
                    ApplicationArea = FixedAssets;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action19)
                {
                    RunObject = page "General Journal Batches";
                    Caption = 'Fixed Assets G/L Journals';
                    ToolTip = 'Post fixed asset transactions, such as acquisition and depreciation, in integration with the general ledger. The FA G/L Journal is a general journal, which is integrated into the general ledger.';
                    ApplicationArea = FixedAssets;
                    RunPageView = where("Template Type" = const(Assets), Recurring = const(false));
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action24)
                {
                    RunObject = page "FA Journal Batches";
                    Caption = 'Fixed Assets Journals';
                    ToolTip = 'Post fixed asset transactions, such as acquisition and depreciation book without integration to the general ledger.';
                    ApplicationArea = FixedAssets;
                    RunPageView = where(Recurring = const(false));
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action20)
                {
                    RunObject = page "FA Reclass. Journal Batches";
                    Caption = 'Fixed Assets Reclass. Journals';
                    ToolTip = 'Transfer, split, or combine fixed assets by preparing reclassification entries to be posted in the fixed asset journal.';
                    ApplicationArea = FixedAssets;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action18)
                {
                    RunObject = page "Insurance List";
                    Caption = 'Insurance';
                    ToolTip = 'Manage insurance policies for fixed assets and monitor insurance coverage.';
                    ApplicationArea = FixedAssets;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action22)
                {
                    RunObject = page "Insurance Journal Batches";
                    Caption = 'Insurance Journals';
                    ToolTip = 'Post entries to the insurance coverage ledger.';
                    ApplicationArea = FixedAssets;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action23)
                {
                    RunObject = page "FA Journal Batches";
                    Caption = 'Recurring Fixed Asset Journals';
                    ToolTip = 'Post recurring fixed asset transactions, such as acquisition and depreciation book without integration to the general ledger.';
                    ApplicationArea = FixedAssets;
                    RunPageView = where(Recurring = const(true));
                    Promoted = true;
                    PromotedCategory = Process;
                }
            }
            group(Action39)
            {
                Caption = 'Posted Documents';
                ToolTip = 'View the posting history for sales, shipments, and inventory.';
                Image = FiledPosted;
                action(Action192)
                {
                    RunObject = page "Posted Imprest Memos";
                    Caption = 'Posted Imprest Memos';
                    Image = PostedVoucherGroup;
                }
                action(Action191)
                {
                    RunObject = page "Posted Imprest Requisitions";
                    Caption = 'Posted Imprest Requisitions';
                    Image = PostedServiceOrder;
                }
                action(Action190)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'Posted Imprest Surrender';
                }
                action(Action25)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Posted Sales Invoices';
                    ToolTip = 'Open the list of posted sales invoices.';
                    ApplicationArea = Basic, Suite;
                    Image = PostedOrder;
                }
                action(Action26)
                {
                    RunObject = page "Posted Sales Credit Memos";
                    Caption = 'Posted Sales Credit Memos';
                    ToolTip = 'Open the list of posted sales credit memos.';
                    ApplicationArea = Basic, Suite;
                    Image = PostedOrder;
                }
                action(Action27)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Posted Purchase Invoices';
                    ToolTip = 'Open the list of posted purchase invoices.';
                    ApplicationArea = Basic, Suite;
                }
                action(Action28)
                {
                    RunObject = page "Posted Purchase Credit Memos";
                    Caption = 'Posted Purchase Credit Memos';
                    ToolTip = 'Open the list of posted purchase credit memos.';
                    ApplicationArea = Basic, Suite;
                }
                action(Action29)
                {
                    RunObject = page "Issued Reminder List";
                    Caption = 'Issued Reminders';
                    ToolTip = 'Open the list of issued reminders.';
                    ApplicationArea = Suite;
                    Image = OrderReminder;
                }
                action(Action30)
                {
                    RunObject = page "Issued Fin. Charge Memo List";
                    Caption = 'Issued Fin. Charge Memos';
                    ToolTip = 'Open the list of issued finance charge memos.';
                    ApplicationArea = Suite;
                    Image = PostedMemo;
                }
                action(Action92)
                {
                    RunObject = page "G/L Registers";
                    Caption = 'G/L Registers';
                    ToolTip = 'View auditing details for all general ledger entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                    ApplicationArea = Basic, Suite;
                    Image = GLRegisters;
                }
                action(Action83)
                {
                    RunObject = page "Cost Registers";
                    Caption = 'Cost Accounting Registers';
                    ToolTip = 'View auditing details for all cost accounting entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                    ApplicationArea = CostAccounting;
                }
                action(Action91)
                {
                    RunObject = page "Cost Budget Registers";
                    Caption = 'Cost Accounting Budget Registers';
                    ToolTip = 'View auditing details for all cost accounting budget entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                    ApplicationArea = CostAccounting;
                }
            }
        }
        area(Creation)
        {
            group(Action10)
            {
                Caption = 'New Document';
                action(Action66)
                {
                    RunObject = page "Sales Credit Memo";
                    AccessByPermission = tabledata "Sales Header" = IMD;
                    Caption = 'Sales &Credit Memo';
                    ToolTip = 'Create a new sales credit memo to revert a posted sales invoice.';
                    ApplicationArea = Basic, Suite;
                    Promoted = false;
                    Image = CreditMemo;
                    RunPageMode = Create;
                }
                action(Action65)
                {
                    RunObject = page "Purchase Credit Memo";
                    AccessByPermission = tabledata "Purchase Header" = IMD;
                    Caption = 'P&urchase Credit Memo';
                    ToolTip = 'Create a new purchase credit memo so you can manage returned items to a vendor.';
                    ApplicationArea = Basic, Suite;
                    Promoted = false;
                    Image = CreditMemo;
                    RunPageMode = Create;
                }
                action(Action144)
                {
                    RunObject = page "Imprest Memo";
                    Caption = 'Imprest Memo';
                    Promoted = false;
                    Image = New;
                    RunPageMode = Create;
                }
                action(Action101)
                {
                    RunObject = page "Imprest Surrender";
                    Caption = 'Imprest Surrender';
                    Promoted = false;
                    Image = NewDocument;
                    RunPageMode = Create;
                }
                action(Action96)
                {
                    RunObject = page "Leave Application Card";
                    Caption = 'Leave Application';
                    Promoted = false;
                    Image = Document;
                    RunPageMode = Create;
                }
                action(Action88)
                {
                    RunObject = page "Purchase Requisition Header";
                    Caption = 'Purchase Requisition';
                    Promoted = false;
                    Image = Document;
                    RunPageMode = Create;
                }
            }
        }
        area(Processing)
        {
            group(Action64)
            {
                Caption = 'Payments';
                action(Action94)
                {
                    RunObject = page "Cash Receipt Journal";
                    Caption = 'Cas&h Receipt Journal';
                    ToolTip = 'Apply received payments to the related non-posted sales documents.';
                    ApplicationArea = Basic, Suite;
                    Image = CashReceiptJournal;
                }
                action(Action95)
                {
                    RunObject = page "Payment Journal";
                    Caption = 'Pa&yment Journal';
                    ToolTip = 'Make payments to vendors.';
                    ApplicationArea = Basic, Suite;
                    Image = PaymentJournal;
                }
            }
            group(Action67)
            {
                Caption = 'Analysis';
                action(Action110)
                {
                    RunObject = page "Analysis View List";
                    Caption = 'Analysis &Views';
                    ToolTip = 'Analyze amounts in your general ledger by their dimensions using analysis views that you have set up.';
                    ApplicationArea = Dimensions;
                    Image = AnalysisView;
                }
                action(Action98)
                {
                    RunObject = page "Analysis by Dimensions";
                    Caption = 'Analysis by &Dimensions';
                    ToolTip = 'Analyze activities using dimensions information.';
                    ApplicationArea = Dimensions;
                    Image = AnalysisViewDimension;
                }
            }
            group(Action73)
            {
                Caption = 'Tasks';
                action(Action68)
                {
                    RunObject = report "Calculate Depreciation";
                    Ellipsis = true;
                    Caption = 'Calculate Deprec&iation';
                    ToolTip = 'Calculate depreciation according to the conditions that you define. If the fixed assets that are included in the batch job are integrated with the general ledger (defined in the depreciation book that is used in the batch job), the resulting entries are transferred to the fixed assets general ledger journal. Otherwise, the batch job transfers the entries to the fixed asset journal. You can then post the journal or adjust the entries before posting, if necessary.';
                    ApplicationArea = FixedAssets;
                    Image = CalculateDepreciation;
                }
                action(Action69)
                {
                    RunObject = report "Import Consolidation from DB";
                    Ellipsis = true;
                    Caption = 'Import Co&nsolidation from Database';
                    ToolTip = 'Import entries from the business units that will be included in a consolidation. You can use the batch job if the business unit comes from the same database in Business Central as the consolidated company.';
                    ApplicationArea = Basic, Suite;
                    Image = ImportDatabase;
                }
                action(Action70)
                {
                    RunObject = page "Bank Acc. Reconciliation";
                    Caption = 'Bank Account R&econciliation';
                    ToolTip = 'View the entries and the balance on your bank accounts against a statement from the bank.';
                    ApplicationArea = Basic, Suite;
                    Image = BankAccountRec;
                }
                action(Action109)
                {
                    RunObject = page "Pmt. Reconciliation Journals";
                    Caption = 'Payment Reconciliation Journals';
                    ToolTip = 'Reconcile unpaid documents automatically with their related bank transactions by importing a bank statement feed or file. In the payment reconciliation journal, incoming or outgoing payments on your bank are automatically, or semi-automatically, applied to their related open customer or vendor ledger entries. Any open bank account ledger entries related to the applied customer or vendor ledger entries will be closed when you choose the Post Payments and Reconcile Bank Account action. This means that the bank account is automatically reconciled for payments that you post with the journal.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ApplyEntries;
                    PromotedCategory = Process;
                    RunPageMode = View;
                }
                action(Action71)
                {
                    RunObject = report "Exch. Rate Adjustment";
                    Ellipsis = true;
                    Caption = 'Adjust E&xchange Rates';
                    ToolTip = 'Adjust general ledger, customer, vendor, and bank account entries to reflect a more updated balance if the exchange rate has changed since the entries were posted.';
                    ApplicationArea = Suite;
                    Image = AdjustExchangeRates;
                }
                action(Action72)
                {
                    RunObject = report "Post Inventory Cost to G/L";
                    Caption = 'P&ost Inventory Cost to G/L';
                    ToolTip = 'Record the quantity and value changes to the inventory in the item ledger entries and the value entries when you post inventory transactions, such as sales shipments or purchase receipts.';
                    ApplicationArea = Basic, Suite;
                    Image = PostInventoryToGL;
                }
                // BC29: Page 'Intrastat Jnl. Batches' is missing
                // action(Action82)
                // {
                    // RunObject = page "Intrastat Jnl. Batches";
                    // Caption = 'Intrastat &Journal';
                    // ToolTip = 'Summarize the value of your purchases and sales with business partners in the EU for statistical purposes and prepare to send it to the relevant authority.';
                    // ApplicationArea = Basic, Suite;
                    // Image = Journal;
                // }
                action(Action81)
                {
                    RunObject = report "Calc. and Post VAT Settlement";
                    Caption = 'Calc. and Pos&t VAT Settlement';
                    ToolTip = 'Close open VAT entries and transfers purchase and sales VAT amounts to the VAT settlement account. For every VAT posting group, the batch job finds all the VAT entries in the VAT Entry table that are included in the filters in the definition window.';
                    ApplicationArea = Basic, Suite;
                    Image = SettleOpenTransactions;
                }
            }
            group(Action97)
            {
                Caption = 'Create';
                action(Action78)
                {
                    RunObject = report "Create Reminders";
                    Ellipsis = true;
                    Caption = 'C&reate Reminders';
                    ToolTip = 'Create reminders for one or more customers with overdue payments.';
                    ApplicationArea = Suite;
                    Image = CreateReminders;
                }
                action(Action79)
                {
                    RunObject = report "Create Finance Charge Memos";
                    Ellipsis = true;
                    Caption = 'Create Finance Charge &Memos';
                    ToolTip = 'Create finance charge memos for one or more customers with overdue payments.';
                    ApplicationArea = Suite;
                    Image = CreateFinanceChargememo;
                }
            }
            group(Action150)
            {
                Caption = 'Reports';
                group(Action151)
                {
                    Caption = 'Financial Statements';
                    Image = ReferenceData;
                    action(Action148)
                    {
                        RunObject = report "Balance Sheet";
                        Caption = 'Balance Sheet';
                        ToolTip = 'View a report that shows your company''s assets, liabilities, and equity.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                    action(Action149)
                    {
                        RunObject = report "Income Statement";
                        Caption = 'Income Statement';
                        ToolTip = 'View a report that shows your company''s income and expenses.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                    action(Action146)
                    {
                        RunObject = report "Statement of Cashflows";
                        Caption = 'Statement of Cash Flows';
                        ToolTip = 'View a financial statement that shows how changes in balance sheet accounts and income affect the company''s cash holdings, displayed for operating, investing, and financing activities respectively.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                    action(Action147)
                    {
                        RunObject = report "Retained Earnings Statement";
                        Caption = 'Statement of Retained Earnings';
                        ToolTip = 'View a report that shows your company''s changes in retained earnings for a specified period by reconciling the beginning and ending retained earnings for the period, using information such as net income from the other financial statements.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                }
                group(Action156)
                {
                    Caption = 'Excel Reports';
                    Image = Excel;
                    action(ExcelTemplatesBalanceSheet)
                    {
                        RunObject = codeunit "Run Acc. Sched. Balance Sheet";
                        Caption = 'Balance Sheet';
                        ToolTip = 'Open a spreadsheet that shows your company''s assets, liabilities, and equity.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ExcelTemplateIncomeStmt)
                    {
                        RunObject = codeunit "Run Acc. Sched. Income Stmt.";
                        Caption = 'Income Statement';
                        ToolTip = 'Open a spreadsheet that shows your company''s income and expenses.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ExcelTemplateCashFlowStmt)
                    {
                        RunObject = codeunit "Run Acc. Sched. CashFlow Stmt.";
                        Caption = 'Cash Flow Statement';
                        ToolTip = 'Open a spreadsheet that shows how changes in balance sheet accounts and income affect the company''s cash holdings.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(ExcelTemplateRetainedEarn)
                    {
                        RunObject = codeunit "Run Acc. Sched. Retained Earn.";
                        Caption = 'Retained Earnings Statement';
                        ToolTip = 'Open a spreadsheet that shows your company''s changes in retained earnings based on net income from the other financial statements.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    // BC29: Codeunit 'Run Template Trial Balance' is missing
                    // action(ExcelTemplateTrialBalance)
                    // {
                        // RunObject = codeunit "Run Template Trial Balance";
                        // Caption = 'Trial Balance';
                        // ToolTip = 'Open a spreadsheet that shows a summary trial balance by account.';
                        // ApplicationArea = Basic, Suite;
                        // Image = Report;
                    // }
                    // BC29: Codeunit 'Run Template Aged Acc. Pay.' is missing
                    // action(ExcelTemplateAgedAccPay)
                    // {
                        // RunObject = codeunit "Run Template Aged Acc. Pay.";
                        // Caption = 'Aged Accounts Payable';
                        // ToolTip = 'Open a spreadsheet that shows a list of aged remaining balances for each vendor by period.';
                        // ApplicationArea = Basic, Suite;
                        // Image = Report;
                    // }
                    // BC29: Codeunit 'Run Template Aged Acc. Rec.' is missing
                    // action(ExcelTemplateAgedAccRec)
                    // {
                        // RunObject = codeunit "Run Template Aged Acc. Rec.";
                        // Caption = 'Aged Accounts Receivable';
                        // ToolTip = 'Open a spreadsheet that shows when customer payments are due or overdue by period.';
                        // ApplicationArea = Basic, Suite;
                        // Image = Report;
                    // }
                }
                action(Action152)
                {
                    RunObject = report "Import Consolidation from DB";
                    Ellipsis = true;
                    Caption = 'Run Consolidation';
                    ToolTip = 'Run the Consolidation report.';
                    ApplicationArea = Suite;
                    Image = ImportDatabase;
                }
            }
            group(Action89)
            {
                Caption = 'History';
                action(Action90)
                {
                    RunObject = page Navigate;
                    Caption = 'Navi&gate';
                    ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                    ApplicationArea = Basic, Suite;
                    Image = Navigate;
                }
            }
        }
    }
}
