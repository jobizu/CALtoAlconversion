page 69086 "Manager Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control21; "Finance Performance")
                {
                }
                part(Control1000000008; "Manager Activities")
                {
                }
                systempart(Control1901420308; Outlook)
                {
                }
                // TODO: part 26 without PagePartID
            }
            group(Control1900724708)
            {
                part(Control24; "Cash Flow Forecast Chart")
                {
                }
                part(Control25; "My Job Queue")
                {
                    Visible = false;
                }
                part(Control1907692008; "My Customers")
                {
                }
                part(Control1902476008; "My Vendors")
                {
                    Visible = false;
                }
                part(Control1905989608; "My Items")
                {
                    Visible = false;
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Action1000000034)
            {
                RunObject = report "Account Schedule";
                Caption = 'Account Schedule';
                Image = ReceivablesPayables;
            }
            action(Action1)
            {
                RunObject = report "Receivables-Payables";
                Caption = 'Recei&vables-Payables';
                Image = ReceivablesPayables;
            }
            action(Action2)
            {
                RunObject = report "Trial Balance/Budget";
                Caption = '&Trial Balance/Budget';
                Image = Report;
            }
            action(Action3)
            {
                RunObject = report "Closing Trial Balance";
                Caption = '&Closing Trial Balance';
                Image = Report;
            }
            action(Action5)
            {
                RunObject = report "Fiscal Year Balance";
                Caption = '&Fiscal Year Balance';
                Image = Report;
            }
            separator(Action6)
            {
            }
            action(Action1000000035)
            {
                RunObject = report Statement;
                Caption = 'Statement';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1000000033)
            {
                RunObject = report "Aged Accounts Receivable";
                Caption = 'Aged Accounts Receivable';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action7)
            {
                RunObject = report "Customer - Balance to Date";
                Caption = 'Customer - &Balance';
                Image = Report;
            }
            action(Action8)
            {
                RunObject = report "Customer - Top 10 List";
                Caption = 'Customer - T&op 10 List';
                Promoted = true;
                PromotedIsBig = false;
                Image = Report;
            }
            action(Action9)
            {
                RunObject = report "Customer - Sales List";
                Caption = 'Customer - S&ales List';
                Image = Report;
            }
            action(Action10)
            {
                RunObject = report "Sales Statistics";
                Caption = 'Sales &Statistics';
                Image = Report;
            }
            separator(Action11)
            {
            }
            action(Action1000000032)
            {
                RunObject = report "validate leave ledger entries";
                Caption = 'Employee Time Sheet';
                Promoted = true;
                PromotedIsBig = false;
                Image = Report;
            }
            // BC29: Report 'Missing Report 50091' is missing
            // action(Action1000000031)
            // {
                // RunObject = report "Missing Report 50091";
                // Caption = 'Detailed Employee Time Sheet';
                // Promoted = true;
                // PromotedIsBig = false;
                // Image = Report;
            // }
            // BC29: Report 'Missing Report 69067' is missing
            // action(Action1000000030)
            // {
                // RunObject = report "Missing Report 69067";
                // Caption = 'Employee Time Sheet-EMB';
                // Promoted = true;
                // PromotedIsBig = false;
                // Image = Report;
            // }
            // BC29: Report 'Missing Report 69066' is missing
            // action(Action1000000029)
            // {
                // RunObject = report "Missing Report 69066";
                // Caption = 'Detailed Employee Time Sheet-EMB';
                // Promoted = true;
                // PromotedIsBig = false;
                // Image = Report;
            // }
            // BC29: Report 'Missing Report 69113' is missing
            // action(Action1000000028)
            // {
                // RunObject = report "Missing Report 69113";
                // Caption = 'Detailed Employee Time Sheet-CHC';
                // Promoted = true;
                // PromotedIsBig = false;
                // Image = Report;
            // }
            separator(Action1000000027)
            {
            }
            // BC29: Report 'Missing Report 50008' is missing
            // action(Action1000000026)
            // {
                // RunObject = report "Missing Report 50008";
                // Caption = 'Daily Job Book Summary';
                // Promoted = true;
                // PromotedIsBig = false;
                // Image = Report;
            // }
            separator(Action1000000025)
            {
            }
        }
        area(Embedding)
        {
            action(Action13)
            {
                RunObject = page "Account Schedule Names";
                Caption = 'Account Schedules';
            }
            action(Action14)
            {
                RunObject = page "Analysis View List";
                Caption = 'Analysis by Dimensions';
                Image = AnalysisViewDimension;
            }
            action(Action16)
            {
                RunObject = page "G/L Budget Names";
                Caption = 'Budgets';
            }
            action(Action1000000006)
            {
                RunObject = page "Leave Balances";
                Caption = 'Leave Balances';
                Image = Employee;
            }
            action(Action22)
            {
                RunObject = page "Customer List";
                Caption = 'Customers';
                Image = Customer;
            }
            action(Action1000000009)
            {
                RunObject = page "Service Contracts";
                Caption = 'Service Contracts';
                Image = ServiceAgreement;
            }
            action(Action23)
            {
                RunObject = page "Contact List";
                Caption = 'Contacts';
                Image = CustomerContact;
            }
        }
        area(Sections)
        {
            group(Action1000000007)
            {
                Caption = 'Employee Self Service';
                Image = HumanResources;
                action(Action1000000004)
                {
                    RunObject = page "Internal Requisitions";
                    Caption = 'Internal Requisitions';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000005)
                {
                    RunObject = page "Approved IR-Released";
                    Caption = 'Approved Internal Requisitions';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000003)
                {
                    RunObject = page "Leave Applications";
                    Caption = 'Leave Applications';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000002)
                {
                    Caption = 'Approved Leave Applications';
                    Image = ServiceAgreement;
                }
            }
            group(Action1000000000)
            {
                Caption = 'Management Approvals';
                Image = Confirm;
                action(Action1000000001)
                {
                    RunObject = page "Approval Entries";
                    Caption = 'Approval Entries';
                    Image = ServiceAgreement;
                }
            }
            group(Action1000000024)
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action(Action1000000023)
                {
                    RunObject = page "Posted Sales Shipments";
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                }
                action(Action1000000022)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                }
                action(Action1000000021)
                {
                    RunObject = page "Posted Return Receipts";
                    Caption = 'Posted Return Receipts';
                    Image = PostedReturnReceipt;
                }
                action(Action1000000020)
                {
                    RunObject = page "Posted Sales Credit Memos";
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                }
                action(Action1000000019)
                {
                    RunObject = page "Posted Service Shipments";
                    Caption = 'Posted Service Shipments';
                    Image = PostedShipment;
                }
                action(Action1000000018)
                {
                    RunObject = page "Posted Service Invoices";
                    Caption = 'Posted Service Invoices';
                    Image = PostedServiceOrder;
                }
                action(Action1000000017)
                {
                    RunObject = page "Posted Service Credit Memos";
                    Caption = 'Posted Service Credit Memos';
                }
                action(Action1000000016)
                {
                    RunObject = page "Posted Purchase Receipts";
                    Caption = 'Posted Purchase Receipts';
                }
                action(Action1000000015)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Posted Purchase Invoices';
                }
                action(Action1000000014)
                {
                    RunObject = page "Posted Return Shipments";
                    Caption = 'Posted Return Shipments';
                }
                action(Action1000000013)
                {
                    RunObject = page "Posted Purchase Credit Memos";
                    Caption = 'Posted Purchase Credit Memos';
                }
                action(Action1000000012)
                {
                    RunObject = page "Issued Reminder List";
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                }
                action(Action1000000011)
                {
                    RunObject = page "Issued Fin. Charge Memo List";
                    Caption = 'Issued Fi. Charge Memos';
                }
                action(Action1000000010)
                {
                    RunObject = page "G/L Registers";
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                }
            }
        }
    }
}
