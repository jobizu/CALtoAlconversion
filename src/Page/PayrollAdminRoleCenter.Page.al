page 69043 "Payroll Admin Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control1000000004; "Payroll Activities")
                {
                }
                systempart(Control1901420308; Outlook)
                {
                }
            }
            group(Control1900724708)
            {
                part(Control21; "My Job Queue")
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
            separator(Action1000000008)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            group(Action1000000039)
            {
                Caption = 'Payslip';
                action(Action5)
                {
                    RunObject = report "1 Page Payslip";
                    Caption = '1 Page Payslip';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000045)
                {
                    RunObject = report "New Payslip";
                    Caption = '2 Page Payslip';
                    Image = Report;
                }
            }
            separator(Action1000000041)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            group(Action1000000042)
            {
                Caption = 'Management Reports';
                action(Action1000000026)
                {
                    RunObject = report "Master Roll Excel Export";
                    Caption = 'Master Roll Excel Export';
                    Image = Report;
                }
                action(Action1000000090)
                {
                    RunObject = report "Master reporterx";
                    Caption = 'Detailed E/D Report';
                    Image = Report;
                }
                action(Action1000000030)
                {
                    RunObject = report "Loans Detailed Report1";
                    Caption = 'Loans Detailed Report';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action4)
                {
                    RunObject = report "Sacco Master report";
                    Caption = 'Sacco Master Roll';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000031)
                {
                    RunObject = report "Loan Balances";
                    Caption = 'Loan Balances';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000044)
                {
                    RunObject = report "Payroll Cost Analysis";
                    Caption = 'Employee Payroll Analysis';
                    Image = Report;
                }
                action(Action1000000047)
                {
                    RunObject = report "Employee Pay Details";
                    Caption = 'Employee Pay Details';
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1000000048)
                {
                    RunObject = report "Net Pay less than the rule";
                    Caption = 'Net Pay less than Rule';
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
            }
            group(Action1000000046)
            {
                Caption = 'Statutory';
                action(Action1000000040)
                {
                    RunObject = report NHIF;
                    Caption = 'NHIF';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000095)
                {
                    RunObject = report "NSSF Reporting";
                    Caption = 'NSSF';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000096)
                {
                    RunObject = report "Monthly PAYE Export";
                    Caption = 'Monthly PAYE Export';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000097)
                {
                    RunObject = report "P9A Report";
                    Caption = 'P9A';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
            }
            group(Action1000000074)
            {
                Caption = 'Payroll Reconcilliation';
                action(Action1000000077)
                {
                    RunObject = report "Zero Earnings Report";
                    Caption = 'Zero Earnings Report';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000076)
                {
                    RunObject = report "Zero Deductions Report";
                    Caption = 'Zero Deductions Report';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000079)
                {
                    RunObject = report "New Employees";
                    Caption = 'New Employees';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000078)
                {
                    RunObject = report "Employees Removed";
                    Caption = 'Employees Removed';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000081)
                {
                    RunObject = report "Negative Pay";
                    Caption = 'Negative Pay';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000075)
                {
                    RunObject = report "Net Pay Less Than 1/3";
                    Caption = 'Net Pay Less Than 1/3';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000029)
                {
                    RunObject = report "Employee Master Roll";
                    Caption = 'Master Roll';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000028)
                {
                    RunObject = report "Employee Master Roll Grouped";
                    Caption = 'Master Roll Per Department';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000014)
                {
                    RunObject = report "Payroll Summary";
                    Caption = 'Payroll Summary';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000027)
                {
                    RunObject = report "Payroll Reconciliation Summary";
                    Caption = 'Payroll Reconciliation Summary';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000024)
                {
                    RunObject = report "Payroll Reconciliation Details";
                    Caption = 'Payroll Reconciliation Details';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
            }
        }
        area(Embedding)
        {
            action(Action1000000007)
            {
                RunObject = page "Employee List-P";
                Caption = 'Employee List';
                Image = Employee;
            }
            action(Action1000000002)
            {
                RunObject = page "Pay Periods";
                Caption = 'Pay Periods';
                Image = Employee;
            }
            action(Action1000000009)
            {
                RunObject = page Earnings;
                Caption = 'Earnings';
                Image = Employee;
            }
            action(Action1000000010)
            {
                RunObject = page Deductions;
                Caption = 'Deductions';
                Image = Employee;
            }
            action(Action1)
            {
                RunObject = page "Payroll Processing List";
                Caption = 'Salary Processing';
                Image = Loaners;
            }
            action(Action3)
            {
                RunObject = page "Approved Salary Vouchers";
                Caption = 'Approved Salary Voucher';
            }
            action(Action1000000011)
            {
                RunObject = page "Brackets Table";
                Caption = 'Brackets Table';
                Image = Employee;
            }
            action(Action1000000005)
            {
                RunObject = page Loans;
                Caption = 'Loans';
                Image = Loaners;
            }
            action(Action1000000012)
            {
                RunObject = page Dimensions;
                Caption = 'Dimensions';
                Image = Employee;
            }
            action(Action1000000013)
            {
                RunObject = page "Employee Posting Group";
                Caption = 'Employee Posting Group';
                Image = Employee;
            }
            action(Action1000000050)
            {
                RunObject = page "Employee PGroups";
                Caption = 'Employee PGroups';
            }
            action(Action1000000015)
            {
                RunObject = page "Employee Bank List";
                Caption = 'Employee Bank List';
                Image = Employee;
            }
            action(Action1000000006)
            {
                RunObject = page "Loan Products";
                Caption = 'Loans Products';
                Image = Loaners;
            }
            action(Action1000000035)
            {
                RunObject = page "Documents E-mailed Log1";
                Caption = 'Documents E-mailed Log';
                Image = Loaners;
            }
        }
        area(Sections)
        {
            group(Action1000000001)
            {
                Caption = 'Management Approvals';
                Image = Confirm;
                action(Action1000000000)
                {
                    RunObject = page "Approval Entries";
                    Caption = 'Approval Entries';
                    Image = ServiceAgreement;
                }
            }
        }
        area(Processing)
        {
            group(Action1000000036)
            {
                Caption = 'Data Import';
                Image = Calculator;
                action(Action1000000022)
                {
                    RunObject = xmlport "Earnings Import";
                    Caption = 'Earnings Import';
                    Image = Import;
                }
                action(Action1000000020)
                {
                    RunObject = xmlport "Ded Import";
                    Caption = 'Deductions Import';
                    Image = Import;
                }
                action(Action1000000033)
                {
                    RunObject = xmlport "Missing XMLport 69056";
                    Caption = 'Import Overtime @1.5';
                    Image = Import;
                }
                action(Action1000000043)
                {
                    RunObject = xmlport "Missing XMLport 69057";
                    Caption = 'Import Overtime @2.0';
                    Image = Import;
                }
            }
            group(Action1000000023)
            {
                Caption = 'Payroll Processing';
                Image = Calculator;
                action(Action1000000021)
                {
                    RunObject = page "Current Earnings/Deductions";
                    Caption = 'Current Earnings/Deductions';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CashReceiptJournal;
                }
                action(Action1000000017)
                {
                    RunObject = report "Payroll Run";
                    Caption = 'Run Payroll Run';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Calculate;
                }
                action(Action1000000016)
                {
                    RunObject = report "Process Loan Interest";
                    Caption = 'Process Loan Interest';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Suggest;
                }
                action(Action1000000025)
                {
                    RunObject = report "Update Payroll Dimensions";
                    Caption = 'Process Update Payroll Dimensions';
                    Image = Report;
                }
                action("Assign Default Earnings/Ded")
                {
                    RunObject = report "Create Director PeriodX";
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Allocate;
                }
                action(Action1000000003)
                {
                    RunObject = report "Update KRA classification";
                    Caption = 'Process Update KRA classification';
                    Image = Report;
                }
                action(Action1000000032)
                {
                    RunObject = page "Closed Earnings/Deductions";
                    Caption = 'Closed Earnings/Deductions';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CashReceiptJournal;
                }
                action(Action1000000049)
                {
                    RunObject = report "Transfer to Journal";
                    Caption = 'Transfer to Journal';
                }
            }
            group(Action1000000038)
            {
                Caption = 'Data Export';
                Image = Calculator;
                action(Action1000000037)
                {
                    RunObject = report "Master Roll Excel Export";
                    Caption = 'Master Roll Excel Export';
                    Image = Export;
                }
                action(Action1000000019)
                {
                    RunObject = report "Employee Biodata";
                    Caption = 'Employee Biodata';
                    Image = Export;
                }
                action(Action1000000085)
                {
                    RunObject = report "EFT/SFI-Admin";
                    Caption = 'EFT';
                    Image = Export;
                }
                action(Action1000000018)
                {
                    RunObject = report "Send PDF Payslips";
                    Caption = 'Send PDF Payslips';
                    Image = Export;
                }
                action(Action1000000034)
                {
                    RunObject = report "Journal Export";
                    Caption = 'Journal Export';
                    Image = Export;
                }
            }
        }
    }
}
