page 57121 "Audit Role center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group("Managers Role Centers")
            {
                part(Control1901197008; "Audit activities")
                {
                }
                part(Control1907692008; "My Customers")
                {
                }
            }
            group(Control1900724708)
            {
                part(Control17; "My Job Queue")
                {
                    Visible = false;
                }
                part(Control1902476008; "My Vendors")
                {
                }
                part(Control18; "Report Inbox Part")
                {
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
            action(Action34)
            {
                RunObject = report "Account Schedule";
                Caption = 'A&ccount Schedule';
                Image = Report;
            }
            group(Action9)
            {
                Caption = '&Trial Balance';
                Image = Balance;
                action(Action32)
                {
                    RunObject = report "Trial Balance";
                    Caption = '&G/L Trial Balance';
                    Image = Report;
                }
                action(Action33)
                {
                    RunObject = report "Bank Acc. - Detail Trial Bal.";
                    Caption = 'Bank &Detail Trial Balance';
                    Image = Report;
                }
                action(Action36)
                {
                    RunObject = report "Trial Balance/Budget";
                    Caption = 'T&rial Balance/Budget';
                    Image = Report;
                }
                action(Action37)
                {
                    RunObject = report "Trial Balance by Period";
                    Caption = 'Trial Balance by &Period';
                    Image = Report;
                }
                action(Action48)
                {
                    RunObject = report "Closing Trial Balance";
                    Caption = 'Closing Tria&l Balance';
                    Image = Report;
                }
            }
            action(Action46)
            {
                RunObject = report "Fiscal Year Balance";
                Caption = '&Fiscal Year Balance';
                Image = Report;
            }
            action(Action47)
            {
                RunObject = report "Balance Comp. - Prev. Year";
                Caption = 'Balance C&omp. . Prev. Year';
                Image = Report;
            }
            separator(Action49)
            {
            }
            action(Action50)
            {
                RunObject = report "Aged Accounts Receivable";
                Caption = '&Aged Accounts Receivable';
                Image = Report;
            }
            action(Action51)
            {
                RunObject = report "Aged Accounts Payable";
                Caption = 'Aged Accou&nts Payable';
                Image = Report;
            }
            action(Action52)
            {
                RunObject = report "Reconcile Cust. and Vend. Accs";
                Caption = 'Reconcile Cust. and &Vend. Accs';
                Image = Report;
            }
            separator(Action53)
            {
            }
            action(Action54)
            {
                RunObject = report "VAT Registration No. Check";
                Caption = 'VAT Reg&istration No. Check';
                Image = Report;
            }
            action(Action55)
            {
                RunObject = report "VAT Exceptions";
                Caption = 'VAT E&xceptions';
                Image = Report;
            }
            action(Action56)
            {
                RunObject = report "VAT Statement";
                Caption = 'VAT State&ment';
                Image = Report;
            }
            action(Action57)
            {
                RunObject = report "VAT- VIES Declaration Tax Auth";
                Caption = 'VAT - VI&ES Declaration Tax Auth';
                Image = Report;
            }
            action(Action58)
            {
                RunObject = report "VAT- VIES Declaration Disk";
                Caption = 'VAT - VIES Declaration Dis&k';
                Image = Report;
            }
            action(Action59)
            {
                RunObject = report "EC Sales List";
                Caption = 'EC &Sales List';
                Image = Report;
            }
        }
        area(Embedding)
        {
            action(Action2)
            {
                RunObject = page "Chart of Accounts";
                Caption = 'Chart of Accounts';
            }
            action(Action63)
            {
                RunObject = page "Bank Account List";
                Caption = 'Bank Accounts';
                Image = BankAccount;
            }
            action(Action12)
            {
                RunObject = page "Customer List";
                Caption = 'Customers';
                Image = Customer;
            }
            action(Action20)
            {
                RunObject = page "Customer List";
                Caption = 'Balance';
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                Image = Balance;
            }
            action(Action3)
            {
                RunObject = page "Vendor List";
                Caption = 'Vendors';
                Image = Vendor;
            }
            action(Action5)
            {
                RunObject = page "Vendor List";
                Caption = 'Balance';
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                Image = Balance;
            }
            action(Action83)
            {
                RunObject = page "Vendor List";
                Caption = 'Payment on Hold';
                RunPageView = where(Blocked = filter(Payment));
            }
            action(Action10)
            {
                RunObject = page "VAT Statement Names";
                Caption = 'VAT Statements';
            }
            action(Action91)
            {
                RunObject = page "Purchase Invoices";
                Caption = 'Purchase Invoices';
            }
            action(Action6)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Purchase Orders';
            }
            action(Action92)
            {
                RunObject = page "Sales Invoice List";
                Caption = 'Sales Invoices';
                Image = Invoice;
            }
            action(Action14)
            {
                RunObject = page "Sales Order List";
                Caption = 'Sales Orders';
                Image = Order;
            }
            action(Action21)
            {
                RunObject = page "Requests to Approve";
                Caption = 'Approvals';
                Image = Approvals;
            }
            action(Action95)
            {
                RunObject = page "General Journal Batches";
                Caption = 'Cash Receipt Journals';
                RunPageView = where("Template Type" = const("Cash Receipts"), Recurring = const(false));
                Image = Journals;
            }
            action(Action96)
            {
                RunObject = page "General Journal Batches";
                Caption = 'Payment Journals';
                RunPageView = where("Template Type" = const(Payments), Recurring = const(false));
                Image = Journals;
            }
            action(Action97)
            {
                RunObject = page "General Journal Batches";
                Caption = 'General Journals';
                RunPageView = where("Template Type" = const(General), Recurring = const(false));
                Image = Journal;
            }
            action(Action98)
            {
                RunObject = page "General Journal Batches";
                Caption = 'Recurring General Journals';
                RunPageView = where("Template Type" = const(General), Recurring = const(true));
            }
            action(Action99)
            {
                RunObject = page "Intrastat Jnl. Batches";
                Caption = 'Intrastat Journals';
            }
        }
        area(Sections)
        {
            group(Action39)
            {
                Caption = 'Posted Documents';
                ToolTip = 'View posted invoices and credit memos, and analyze G/L registers.';
                Image = FiledPosted;
                action(Action11)
                {
                    RunObject = page "Posted Sales Shipments";
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                }
                action(Action25)
                {
                    RunObject = page "Posted Sales Invoices";
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                }
                action(Action13)
                {
                    RunObject = page "Posted Return Receipts";
                    Caption = 'Posted Return Receipts';
                    Image = PostedReturnReceipt;
                }
                action(Action26)
                {
                    RunObject = page "Posted Sales Credit Memos";
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                }
                action(Action100)
                {
                    RunObject = page "Posted Purchase Receipts";
                    Caption = 'Posted Purchase Receipts';
                }
                action(Action27)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Posted Purchase Invoices';
                }
                action(Action101)
                {
                    RunObject = page "Posted Return Shipments";
                    Caption = 'Posted Return Shipments';
                }
                action(Action28)
                {
                    RunObject = page "Posted Purchase Credit Memos";
                    Caption = 'Posted Purchase Credit Memos';
                }
                action(Action29)
                {
                    RunObject = page "Issued Reminder List";
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                }
                action(Action30)
                {
                    RunObject = page "Issued Fin. Charge Memo List";
                    Caption = 'Issued Fi. Charge Memos';
                }
                action(Action102)
                {
                    RunObject = page "G/L Registers";
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                }
            }
            group(Action22)
            {
                Caption = 'Approvals';
                ToolTip = 'Request approval of your documents, cards, or journal lines or, as the approver, approve requests made by other users.';
                action(Action24)
                {
                    RunObject = page "Approval Entries";
                    Caption = 'Requests Sent for Approval';
                    RunPageView = sorting("Record ID to Approve", "Workflow Step Instance ID", "Sequence No.") order(ascending) where(Status = filter(Open));
                    Image = Approvals;
                }
                action(RequestsToApprove)
                {
                    RunObject = page "Requests to Approve";
                    Caption = 'Requests to Approve';
                    Image = Approvals;
                }
            }
            group(Action31)
            {
                Caption = 'Administration';
                Image = Administration;
                action(Action38)
                {
                    RunObject = page Currencies;
                    Caption = 'Currencies';
                    Image = Currency;
                }
                action(Action40)
                {
                    RunObject = page "Accounting Periods";
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                }
                action(Action41)
                {
                    RunObject = page "No. Series";
                    Caption = 'Number Series';
                }
            }
        }
        area(Creation)
        {
            action(Action15)
            {
                RunObject = page "Customer Card";
                Caption = 'C&ustomer';
                Promoted = false;
                Image = Customer;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action8)
            {
                RunObject = page "Sales Invoice";
                Caption = 'Sales &Invoice';
                Promoted = false;
                Image = Invoice;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action7)
            {
                RunObject = page Receipt;
                Caption = 'Cash Receipt';
                Promoted = false;
                Image = CreditMemo;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action4)
            {
                RunObject = page "Finance Charge Memo";
                Caption = 'Sales &Fin. Charge Memo';
                Promoted = false;
                Image = FinChargeMemo;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action1)
            {
                RunObject = page Reminder;
                Caption = 'Sales &Reminder';
                Promoted = false;
                Image = Reminder;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            separator(Action554)
            {
            }
            action(Action555)
            {
                RunObject = page "Vendor Card";
                Caption = '&Vendor';
                Promoted = false;
                Image = Vendor;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action556)
            {
                RunObject = page "Purchase Invoice";
                Caption = '&Purchase Invoice';
                Promoted = false;
                Image = Invoice;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
        }
        area(Processing)
        {
            separator(Action67)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action(Action74)
            {
                RunObject = page "Cash Receipt Journal";
                Caption = 'Cash Re&ceipt Journal';
                Image = CashReceiptJournal;
            }
            action(Action75)
            {
                RunObject = page "Payment Journal";
                Caption = 'Payment &Journal';
                Image = PaymentJournal;
            }
            action(Action19)
            {
                RunObject = page "Payment Registration";
                Caption = 'Payment Registration';
                Image = Payment;
            }
            separator(Action77)
            {
            }
            action(Action78)
            {
                RunObject = page "Bank Acc. Reconciliation";
                Caption = 'B&ank Account Reconciliations';
                Image = BankAccountRec;
            }
            action(Action110)
            {
                RunObject = report "Adjust Exchange Rates";
                Ellipsis = true;
                Caption = 'Adjust E&xchange Rates';
                Image = AdjustExchangeRates;
            }
            action(Action112)
            {
                RunObject = report "Post Inventory Cost to G/L";
                Ellipsis = true;
                Caption = 'Post Inventor&y Cost to G/L';
                Image = PostInventoryToGL;
            }
            action(Action113)
            {
                RunObject = report "Calc. and Post VAT Settlement";
                Ellipsis = true;
                Caption = 'Calc. and Pos&t VAT Settlement';
                Image = SettleOpenTransactions;
            }
            separator(Action84)
            {
                Caption = 'Administration';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action(Action86)
            {
                RunObject = page "Sales & Receivables Setup";
                Caption = 'Sa&les && Receivables Setup';
                Image = Setup;
            }
            separator(Action89)
            {
                Caption = 'History';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action(Action90)
            {
                RunObject = page Navigate;
                Caption = 'Navi&gate';
                Image = Navigate;
            }
        }
    }
}
