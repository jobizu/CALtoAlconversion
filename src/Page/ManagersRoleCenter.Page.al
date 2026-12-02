page 65131 "Manager's  Role Center"
{
    Caption = 'Manager''s  Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control139; "Headline RC Business Manager")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control16; "Grant Activities")
            {
                AccessByPermission = tabledata "Activities Cue" = I;
                ApplicationArea = Basic, Suite;
            }
            part(Control55; "Help And Chart Wrapper")
            {
                // BC29: 'Table System.Environment.Configuration."Guided Experience Item"' is inaccessible due to its protection level
                // AccessByPermission = tabledata "Guided Experience Item" = I;
                Caption = '';
                ToolTip = 'Specifies the view of your business assistance';
                ApplicationArea = Basic, Suite;
            }
            part(Control7; "My Accounts")
            {
                Caption = 'Favorite Accounts';
                ApplicationArea = Basic, Suite;
            }
            part(Control9; "Trial Balance")
            {
                AccessByPermission = tabledata "G/L Entry" = R;
                ApplicationArea = Basic, Suite;
            }
            part(Control98; "Power BI Embedded Report Part")
            {
                AccessByPermission = tabledata "Power BI User Configuration" = I;
                ApplicationArea = Basic, Suite;
            }
            part(Control46; "Team Member Activities No Msgs")
            {
                ApplicationArea = Suite;
            }
            // BC29: Page 'O365 Link to Financials' is missing
            // part(Control113; "O365 Link to Financials")
            // {
                // Caption = ' ';
                // ApplicationArea = Invoicing;
            // }
            part(Control96; "Report Inbox Part")
            {
                AccessByPermission = tabledata "Report Inbox" = IMD;
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Import Items")
            {
                RunObject = xmlport "Import Items";
                Promoted = true;
                Visible = false;
            }
            action("User Task List")
            {
                RunObject = page "User Task List";
                Caption = 'Assign Tasks';
            }
            group(Action47)
            {
                Caption = '&SelfService';
                Image = Tools;
                action(Action48)
                {
                    RunObject = page "Imprest Memo";
                    Caption = 'Imprest Memo';
                    Promoted = false;
                    Image = New;
                    RunPageMode = Create;
                }
                action("Imprest Requisition")
                {
                    RunObject = page "Imprest Requisition";
                    Caption = 'Imprest Requisition';
                    Promoted = false;
                    Image = NewDocument;
                    RunPageMode = Create;
                }
                action(Action45)
                {
                    RunObject = page "Imprest Surrender";
                    Caption = 'Imprest Surrender';
                    Promoted = false;
                    Image = NewDocument;
                    RunPageMode = Create;
                }
                action(Action41)
                {
                    RunObject = page "Leave Application Card";
                    Caption = 'Leave Application';
                    Promoted = false;
                    Image = Document;
                    RunPageMode = Create;
                }
                action(Action43)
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
            group(Action144)
            {
                Caption = 'New';
                Image = New;
                action(Action100)
                {
                    RunObject = page "Customer Card";
                    AccessByPermission = tabledata Customer = IMD;
                    Caption = 'Funding Agencies';
                    ToolTip = 'Register a new =Funding Agent';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Funding Class" = const(Grant));
                    Image = Customer;
                    RunPageMode = Create;
                }
                action(Action20)
                {
                    RunObject = page "Contact Card";
                    Caption = 'Collaborator & Partners';
                }
            }
            group(Action97)
            {
                Caption = 'Reports';
                group(Action83)
                {
                    Caption = 'Financial Reports';
                    Image = ReferenceData;
                    action(Action82)
                    {
                        RunObject = report "Balance Sheet";
                        Caption = 'Balance Sheet';
                        ToolTip = 'View your company''s assets, liabilities, and equity.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                    action(Action81)
                    {
                        RunObject = report "Income Statement";
                        Caption = 'Income Statement';
                        ToolTip = 'View your company''s income and expenses.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = Report;
                        PromotedCategory = Report;
                    }
                    action(Action80)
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
                    action(Action78)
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
                group(Action34)
                {
                    Caption = 'Management Reports';
                    Image = ReferenceData;
                    action("Corporate Strategic Plan")
                    {
                        RunObject = report "Corporate Strategic Plan";
                    }
                    action("Annual Strategy Workplan")
                    {
                        RunObject = report "Annual Strategy Workplan";
                    }
                    action("Research Center Grants")
                    {
                        RunObject = report "Research Center Grants";
                        Caption = 'Grants Per Research Center';
                    }
                    action("Research Center Projects")
                    {
                        RunObject = report "Research Center Projects";
                        Caption = 'Projects Per Research Center';
                    }
                    action("Research Center Profiles")
                    {
                        RunObject = report "Research Center Profile";
                    }
                    action("Researcher Profile")
                    {
                        RunObject = report "Researcher Profile";
                    }
                }
                group(Action30)
                {
                    Caption = 'Self Service Reports';
                    Image = ReferenceData;
                    action(Action37)
                    {
                        RunObject = report "Imprest Memo";
                        Caption = 'Imprest Memo';
                        Image = Report;
                    }
                    action(Action36)
                    {
                        RunObject = report "Imprest Requisition";
                        Caption = 'Imprest Requisition';
                        Image = Report;
                    }
                    action(Action35)
                    {
                        RunObject = report "Imprest Surrender";
                        Caption = 'Imprest Surrender';
                        Image = Report;
                    }
                    separator(Action33)
                    {
                    }
                    action(Action32)
                    {
                        RunObject = report "Leave Application";
                        Caption = ' Leave Application Print Out';
                        Image = Report;
                    }
                    separator(Action31)
                    {
                    }
                }
            }
        }
        area(Reporting)
        {
            group(Action122)
            {
                Caption = 'Excel Reports';
                Image = Excel;
                action(ExcelTemplatesBalanceSheet)
                {
                    RunObject = codeunit "Run Acc. Sched. Balance Sheet";
                    Caption = 'Balance Sheet';
                    ToolTip = 'Open a spreadsheet that shows your company''s assets, liabilities, and equity.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(ExcelTemplateIncomeStmt)
                {
                    RunObject = codeunit "Run Acc. Sched. Income Stmt.";
                    Caption = 'Income Statement';
                    ToolTip = 'Open a spreadsheet that shows your company''s income and expenses.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(ExcelTemplateCashFlowStmt)
                {
                    RunObject = codeunit "Run Acc. Sched. CashFlow Stmt.";
                    Caption = 'Cash Flow Statement';
                    ToolTip = 'Open a spreadsheet that shows how changes in balance sheet accounts and income affect the company''s cash holdings.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                // BC29: Codeunit 'Run Template Trial Balance' is missing
                // action(ExcelTemplateTrialBalance)
                // {
                    // RunObject = codeunit "Run Template Trial Balance";
                    // Caption = 'Trial Balance';
                    // ToolTip = 'Open a spreadsheet that shows a summary trial balance by account.';
                    // ApplicationArea = Basic, Suite;
                    // Promoted = true;
                    // PromotedIsBig = true;
                    // Image = Report;
                    // PromotedCategory = Report;
                // }
            }
        }
        area(Embedding)
        {
            action(Action14)
            {
                RunObject = page "Legal Entity List";
                Caption = 'Legal Entity';
                ToolTip = 'Legal Entity List ';
                ApplicationArea = Basic, Suite;
            }
            action(Action6)
            {
                RunObject = page "Board List";
                Caption = 'Board';
                ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
                ApplicationArea = Basic, Suite;
            }
            action(Action15)
            {
                RunObject = page "Directorate List";
                Caption = 'Directorates';
                ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                ApplicationArea = Basic, Suite;
            }
            action("Research Center List")
            {
                RunObject = page "Center List";
                Caption = 'Research Centers';
                ToolTip = 'View or organize the general ledger accounts that store your financial data. All values from business transactions or internal adjustments end up in designated G/L accounts. Business Central includes a standard chart of accounts that is ready to support businesses in your country, but you can change the default accounts and add new ones.';
                ApplicationArea = Basic, Suite;
            }
            action("Department List")
            {
                RunObject = page "Department List";
                Caption = 'Departments';
                ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
                ApplicationArea = Basic, Suite;
                Image = BankAccount;
            }
            action("Research Program List")
            {
                RunObject = page "Research Program List";
                Caption = 'Research Programs';
            }
        }
        area(Sections)
        {
            group(Action39)
            {
                Caption = 'Finance';
                ToolTip = 'Collect and make payments, prepare statements, and reconcile bank accounts.';
                Image = Journals;
                action(Action3)
                {
                    RunObject = page "Chart of Accounts";
                    Caption = 'Chart of Accounts';
                    ToolTip = 'View or organize the general ledger accounts that store your financial data. All values from business transactions or internal adjustments end up in designated G/L accounts. Business Central includes a standard chart of accounts that is ready to support businesses in your country, but you can change the default accounts and add new ones.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action63)
                {
                    RunObject = page "G/L Budget Names";
                    Caption = 'G/L Budgets';
                    ToolTip = 'View summary information about the amount budgeted for each general ledger account in different time periods.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("[Procurement Plans List ]")
                {
                    RunObject = page "Procurement Plans List";
                    Caption = 'Procurement Plan';
                }
                action(Action74)
                {
                    RunObject = page "Account Schedule Names";
                    Caption = 'Account Schedules';
                    ToolTip = 'Get insight into the financial data stored in your chart of accounts. Account schedules analyze figures in G/L accounts, and compare general ledger entries with general ledger budget entries. For example, you can view the general ledger entries as percentages of the budget entries. Account schedules provide the data for core financial statements and views, such as the Cash Flow chart.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                }
            }
            group(Action42)
            {
                Caption = 'Cash Management';
                ToolTip = 'Process incoming and outgoing payments. Set up bank accounts and service connections for electronic banking.';
                action(Action23)
                {
                    RunObject = page "Bank Account List";
                    Caption = 'Bank Accounts';
                    ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = BankAccount;
                    PromotedCategory = Process;
                }
                action(Action19)
                {
                    RunObject = page "Bank Account Statement List";
                    Caption = 'Bank Acc. Statements';
                    ToolTip = 'View statements for selected bank accounts. For each bank transaction, the report shows a description, an applied amount, a statement amount, and other information.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = BankAccountStatement;
                    PromotedCategory = Process;
                }
            }
            group(Action40)
            {
                Caption = 'Grants Management';
                ToolTip = 'Make quotes, orders, and credit memos to customers. Manage customers and view transaction history.';
                Image = Sales;
                action("Open External funding Announcement")
                {
                    RunObject = page "Open External Calls";
                }
                action("Open Internal funding Announcement")
                {
                    RunObject = page "Open Internal Calls";
                }
                action("[External Research Proposals ]")
                {
                    RunObject = page "External Research Proposals";
                }
                action("Internal Research Proposals")
                {
                    RunObject = page "Internal Research Proposals";
                }
                action("[Open Projects ]")
                {
                    RunObject = page "Open Projects";
                    Caption = 'Ongoing Projects ';
                }
                action("[Closed Projects ]")
                {
                    RunObject = page "Closed Projects";
                    Caption = 'Closed Projects ';
                }
            }
            group(Action2)
            {
                Caption = 'M&E';
                action("Corporate Strategic Plans")
                {
                    RunObject = page "Corporate Strategic Plans";
                }
                action("Annual Strategy Workplans")
                {
                    RunObject = page "Annual Strategy Workplans";
                }
            }
            group(Action59)
            {
                Caption = 'My Request';
                // TODO: C/AL property not converted: ActionContainerType=HomeItems
                action(Action58)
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
                action(Action56)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'My Store Requisitions';
                    Image = Document;
                }
                action(Action54)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'My Imprest Surrenders';
                    Image = Document;
                }
                action(Action53)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'My Leave Applications';
                    Image = ServiceCode;
                }
                action(Action52)
                {
                    RunObject = page "ICT Helpdesk Request List";
                    Caption = 'ICT Helpdesk Request';
                    Visible = false;
                    Enabled = false;
                    Image = SendTo;
                }
                action(Action51)
                {
                    RunObject = page "Purchase Requisitions List";
                    Caption = 'My Purchase Requisitions';
                    Image = Loaners;
                }
                action("Fleet Requisition List")
                {
                    RunObject = page "Fleet Requisition List";
                }
                action(Action49)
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
        }
    }

    /*
    CurrPage."Help And Setup List".ShowFeatured;
    */
}
