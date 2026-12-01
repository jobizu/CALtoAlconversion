page 69076 "HR Manager Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control1904652008; "HR Manager Activities")
                {
                }
                systempart(Control1000000050; MyNotes)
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
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action6)
                {
                    RunObject = report "New 2 page Payslip";
                    Caption = '2 Page Payslip';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action(Action1000000003)
                {
                    RunObject = report "New 3 page Payslipx";
                    Caption = '3 Page Payslip';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
                action("HR Leave Applications List")
                {
                    RunObject = report "HR Leave Applications List";
                }
                action("HR Leave Statement")
                {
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
            }
            group(Action1000000046)
            {
                Caption = 'Statutory';
                action(Action1000000040)
                {
                    RunObject = report "P9A Report";
                    Caption = 'P9A';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Report;
                }
            }
        }
        area(Embedding)
        {
            group(Action1000000053)
            {
                Caption = 'Positions';
            }
            action(Action1000000007)
            {
                RunObject = page "Employee List-HR";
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
                action(Action1000000051)
                {
                    RunObject = page "Posted Leave Days";
                    Caption = 'Posted Leave Days';
                    Image = Employee;
                }
            }
        }
        area(Sections)
        {
            group(Action1000000006)
            {
                Caption = 'Employee Self Service';
                Image = HumanResources;
                action(Action1000000047)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'Leave Applications';
                    RunPageView = sorting("Application Code") order(descending);
                    Image = ServiceAgreement;
                }
                action(Action1000000013)
                {
                    RunObject = page "Approved Leave Applications";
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
                action(Action1000000044)
                {
                    RunObject = page Dimensions;
                    Caption = 'Dimensions';
                    Image = Employee;
                }
                action(Action1000000018)
                {
                    RunObject = page "HR Setup List";
                    Caption = 'Human Resources Setup';
                    Image = AccountingPeriods;
                }
                action(Action1000000005)
                {
                    RunObject = page "Employee Posting Group";
                    Caption = 'Employee Posting Group';
                    Image = AccountingPeriods;
                }
                action(Action1000000043)
                {
                    RunObject = page "Leave Types";
                    Caption = 'Leave Types';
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
                action(Action1000000064)
                {
                    RunObject = page "Pay Periods";
                    Caption = 'Pay Periods';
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
            group(Action1000000019)
            {
                Caption = 'Company Information';
                action(Action1000000020)
                {
                    RunObject = page "Company Information";
                    Caption = 'Company Information';
                    Promoted = false;
                    Image = companyinformation;
                }
                action(Action1000000021)
                {
                    RunObject = page Comittees;
                    Caption = 'Comittees';
                    Promoted = false;
                    Image = Customer;
                }
                action(Action1000000022)
                {
                    RunObject = page "Committee Members";
                    Caption = 'Committee Members';
                    Promoted = false;
                    Image = Relatives;
                }
                action(Action1000000025)
                {
                    RunObject = page "Rules and Regulations";
                    Caption = 'Rules and Regulations';
                    Promoted = false;
                    Image = Permission;
                }
                action(Action1000000024)
                {
                    RunObject = page "Company Activities";
                    Caption = 'Company Activities';
                    Promoted = false;
                    Image = Action;
                }
                action(Action1000000027)
                {
                    RunObject = page "Base Calendar Card";
                    Caption = 'Company Calendar';
                    Promoted = false;
                    Image = AbsenceCalendar;
                }
            }
            group(Action1000000036)
            {
                Caption = 'Man Power Planning';
                Image = Calculator;
                action(Action1000000029)
                {
                    RunObject = page Positions;
                    Caption = 'Positions';
                    Promoted = false;
                    Image = Category;
                }
                action(Action1000000033)
                {
                    RunObject = page "Vacant Positions";
                    Caption = 'Vacant Positions';
                    Image = Category;
                }
                action(Action1000000032)
                {
                    RunObject = page "Overstaffed Positions";
                    Caption = 'Over Staffed Positions';
                    Image = Category;
                }
                action(Action1000000028)
                {
                    RunObject = page "Jobs Supervised";
                    Caption = 'Jobs Supervised';
                    Promoted = false;
                    Image = Hierarchy;
                }
                action(Action1000000030)
                {
                    RunObject = page "Job Specification";
                    Caption = 'Job Specification';
                    Promoted = false;
                    Image = Skills;
                }
                action(Action1000000034)
                {
                    RunObject = page "Job Responsilibilty";
                    Caption = 'Job Responsibility';
                    Promoted = false;
                    Image = ResourceSkills;
                }
                action(Action1000000035)
                {
                    RunObject = page "J. Working Relationship";
                    Caption = 'Job Working Relationship';
                    Promoted = false;
                    Image = Allocations;
                }
            }
            group(Action1000000023)
            {
                Caption = 'Leave Management';
                Image = Calculator;
                action(Action1000000061)
                {
                    RunObject = page "Leave Balances";
                    Caption = 'Leave Balances';
                    Image = Balance;
                }
                action(Action1000000017)
                {
                    RunObject = report "Accrue Leave";
                    Caption = 'Accrue Annual Leave';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Calculate;
                }
                action(Action1000000031)
                {
                    RunObject = page "Leave Posting Journal";
                    Caption = 'Leave Posting Journal';
                    Visible = false;
                    Image = GLJournal;
                }
                action("HR Leave Adjustment")
                {
                    RunObject = page "HR Leave Adjustment";
                }
            }
            group(Action1000000049)
            {
                Caption = 'Disciplinary Management';
                Image = Calculator;
            }
            group(Action1000000063)
            {
                Caption = 'Absence';
                action(Action1000000062)
                {
                    RunObject = page "Absence Registration";
                    Caption = 'Absence Registration';
                    Image = Absence;
                }
            }
            group(Action1000000009)
            {
                Caption = 'Training';
                action(Action1000000012)
                {
                    RunObject = page "Training Needs";
                    Caption = 'Training Needs';
                    Image = Forecast;
                }
            }
        }
    }
}
