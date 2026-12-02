page 69085 "HR SO Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control1904652008; "HR SO Activities")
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
                    RunObject = report "New Payslipx";
                    Caption = '1 Page Payslip';
                    Promoted = false;
                    Image = Report;
                }
                action(Action6)
                {
                    RunObject = report "New 2 page Payslip";
                    Caption = '2 Page Payslip';
                    Promoted = false;
                    Image = Report;
                }
                action(Action1000000003)
                {
                    RunObject = report "New 3 page Payslipx";
                    Caption = '3 Page Payslip';
                    Promoted = false;
                    Image = Report;
                }
            }
            separator(Action1000000041)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            group(Action1000000046)
            {
                Caption = 'Statutory';
                action(Action1000000040)
                {
                    RunObject = report "P9A Report";
                    Caption = 'P9A';
                    Promoted = false;
                    Image = Report;
                }
            }
        }
        area(Embedding)
        {
            group(Action1000000053)
            {
                Caption = 'Positions';
                action(Action1000000019)
                {
                    RunObject = page Positions;
                    Caption = 'Positions';
                    Image = Employee;
                }
                action(Action1000000054)
                {
                    RunObject = page "Vacant Positions";
                    Caption = 'Vacant Positions';
                    Image = Employee;
                }
                action(Action1000000055)
                {
                    RunObject = page "Overstaffed Positions";
                    Caption = 'Over Staffed Positions';
                    Image = Employee;
                }
            }
            action(Action1000000007)
            {
                RunObject = page "Employee List-P";
                Caption = 'Employee List';
                Image = Employee;
            }
            group(Action1000000048)
            {
                Caption = 'Leave';
                action(Action1000000002)
                {
                    RunObject = page "Leave Balances";
                    Caption = 'Leave Balances';
                    Image = Employee;
                }
                action(Action1000000050)
                {
                    RunObject = page "Leave Posting Journal";
                    Caption = 'Leave Posting Journal';
                    Image = Employee;
                }
                action(Action1000000051)
                {
                    RunObject = page "Posted Leave Days";
                    Caption = 'Posted Leave Days';
                    Image = Employee;
                }
            }
            group(Action1000000049)
            {
                Caption = 'Training';
                action(Action1000000009)
                {
                    RunObject = page "Training Needs";
                    Caption = 'Training Needs';
                    Image = Employee;
                }
            }
            action(Action1000000012)
            {
                RunObject = page Dimensions;
                Caption = 'Dimensions';
                Image = Employee;
            }
        }
        area(Sections)
        {
            group(Action1000000006)
            {
                Caption = 'Employee Self Service';
                Image = HumanResources;
                action(Action1000000005)
                {
                    RunObject = page "Internal Requisitions";
                    Caption = 'Internal Requisitions';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000004)
                {
                    RunObject = page "Approved IR-Released";
                    Caption = 'Approved Internal Requisitions';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000047)
                {
                    RunObject = page "Leave Applications";
                    Caption = 'Leave Applications';
                    RunPageView = sorting("Document Type", "No.") order(ascending);
                    Image = ServiceAgreement;
                }
                action(Action1000000013)
                {
                    Caption = 'Approved Leave Applications';
                    Image = ServiceAgreement;
                }
            }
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
            group(Action1000000014)
            {
                Caption = 'Administration';
                Image = Administration;
                action(Action1000000018)
                {
                    RunObject = page "HR Setup List";
                    Caption = 'Human Resources Setup';
                    Image = AccountingPeriods;
                }
                action(Action1000000011)
                {
                    RunObject = page "Human Res. Units of Measure";
                    Caption = 'Human Res. Units of Measure';
                    Image = AccountingPeriods;
                }
                action(Action1000000010)
                {
                    RunObject = page "Causes of Absence";
                    Caption = 'Registration Codes';
                }
                action(Action1000000037)
                {
                    RunObject = page "Causes of Inactivity";
                    Caption = 'Causes of Inactivity';
                    Image = Currency;
                }
                action(Action1000000016)
                {
                    RunObject = page "Grounds for Termination";
                    Caption = 'Grounds for Termination';
                    Image = AccountingPeriods;
                }
                action(Action1000000015)
                {
                    RunObject = page Unions;
                    Caption = 'Unions';
                }
                action(Action1000000056)
                {
                    RunObject = page "Employment Contracts";
                    Caption = 'Employment Contracts';
                    Image = Currency;
                }
                action(Action1000000052)
                {
                    RunObject = page Relatives;
                    Caption = 'Relatives';
                    Image = Employee;
                }
                action(Action1000000038)
                {
                    RunObject = page "Misc. Articles";
                    Caption = 'Misc. Articles';
                }
                action(Action1000000060)
                {
                    RunObject = page Confidential;
                    Caption = 'Confidential';
                }
                action(Action1000000059)
                {
                    RunObject = page Qualifications;
                    Caption = 'Qualifications';
                    Image = Currency;
                }
                action(Action1000000058)
                {
                    RunObject = page "Employee Statistics Groups";
                    Caption = 'Employee Statistics Groups';
                    Image = Employee;
                }
            }
        }
        area(Processing)
        {
            group(Action1000000036)
            {
                Caption = 'Data Import';
                Image = Calculator;
                // BC29: XmlPort 'Missing XMLport 69025' is missing
                // action(Action1000000033)
                // {
                    // RunObject = xmlport "Missing XMLport 69025";
                    // Caption = 'Import Employee Details';
                    // Promoted = true;
                    // PromotedIsBig = true;
                    // Image = Import;
                    // PromotedCategory = Process;
                // }
                // BC29: XmlPort 'Missing XMLport 69020' is missing
                // action(Action1000000022)
                // {
                    // RunObject = xmlport "Missing XMLport 69020";
                    // Caption = 'Import Posting Group';
                    // Promoted = true;
                    // PromotedIsBig = true;
                    // Image = Import;
                    // PromotedCategory = Process;
                // }
                // BC29: XmlPort 'Missing XMLport 69031' is missing
                // action(Action1000000020)
                // {
                    // RunObject = xmlport "Missing XMLport 69031";
                    // Caption = 'Import Import Emp Bank Details';
                    // Promoted = true;
                    // PromotedIsBig = true;
                    // Image = Import;
                    // PromotedCategory = Process;
                // }
            }
            group(Action1000000023)
            {
                Caption = 'Payroll Processing';
                Image = Calculator;
                action(Action1000000017)
                {
                    RunObject = report "Accrue Leave";
                    Caption = 'Accrue Annual Leave';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Calculate;
                }
            }
        }
    }
}
