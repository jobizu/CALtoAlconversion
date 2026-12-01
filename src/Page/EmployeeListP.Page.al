page 69015 "Employee List-P"
{
    Editable = false;
    Caption = 'Employee List';
    DeleteAllowed = false;
    SourceTable = Employee;
    SourceTableView = where(Status = const(Active));
    PageType = List;
    CardPageId = "Employee Card-P";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                }
                field(FullName; FullName)
                {
                    Caption = 'Full Name';
                }
                field("First Name"; "First Name")
                {
                    Visible = true;
                }
                field("Middle Name"; "Middle Name")
                {
                    Visible = true;
                }
                field("Last Name"; "Last Name")
                {
                    Visible = true;
                }
                field("Salary Scale"; "Salary Scale")
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field(Status; Status)
                {
                }
                field("Termination Date"; "Termination Date")
                {
                }
                field("Reason for termination Code"; "Grounds for Term. Code")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Branch; Branch)
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Bank Branch Name"; "Bank Branch Name")
                {
                }
                field("Staffing Group"; "Staffing Group")
                {
                }
                field(Paypoint; Paypoint)
                {
                }
                field("Posting Group"; "Posting Group")
                {
                }
                field("Employee's Bank"; "Employee's Bank")
                {
                }
                field("Bank Branch"; "Bank Branch")
                {
                }
                field("Bank Account Number"; "Bank Account Number")
                {
                }
                field("ID Number"; "ID Number")
                {
                }
                field("NSSF No."; "NSSF No.")
                {
                }
                field("N.H.I.F No"; "N.H.I.F No")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field(Address; Address)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field("Employee Type"; "Employee Type")
                {
                }
                field("Employement Terms"; "Employement Terms")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action33)
            {
                Caption = 'E&mployee';
                Image = Employee;
                action(Action43)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Employee), "No." = field("No.");
                    Image = ViewComments;
                }
                group(Action20)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action184)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        RunPageLink = "Table ID" = const(5200), "No." = field("No.");
                        Image = Dimensions;
                    }
                    action(Action19)
                    {
                        Caption = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Employee: Record Employee;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(Employee);
                            DefaultDimMultiple.SetMultiEmployee(Employee);
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                action(Action44)
                {
                    RunObject = page "Employee Picture";
                    Caption = '&Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action45)
                {
                    RunObject = page "Alternative Address List";
                    Caption = '&Alternative Addresses';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Addresses;
                }
                action(Action46)
                {
                    RunObject = page "Employee Relatives";
                    Caption = '&Relatives';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Relatives;
                }
                action(Action47)
                {
                    RunObject = page "Misc. Article Information";
                    Caption = 'Mi&sc. Article Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Filed;
                }
                action(Action48)
                {
                    RunObject = page "Confidential Information";
                    Caption = 'Co&nfidential Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Lock;
                }
                action(Action49)
                {
                    RunObject = page "Employee Qualifications";
                    Caption = 'Q&ualifications';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Certificate;
                }
                action(Action50)
                {
                    RunObject = page "Employee Absences";
                    Caption = 'A&bsences';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Absence;
                }
                separator(Action51)
                {
                }
                action(Action54)
                {
                    RunObject = page "Empl. Absences by Categories";
                    Caption = 'Absences by Ca&tegories';
                    RunPageLink = "No." = field("No."), "Employee No. Filter" = field("No.");
                    Image = AbsenceCategory;
                }
                action(Action55)
                {
                    RunObject = page "Misc. Articles Overview";
                    Caption = 'Misc. Articles &Overview';
                    Image = FiledOverview;
                }
                action(Action56)
                {
                    RunObject = page "Confidential Info. Overview";
                    Caption = 'Con&fidential Info. Overview';
                    Image = ConfidentialOverview;
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
         UserSetup.GET(USERID);

        //IF UserSetup."Interbank Amt Approval Limit"=FALSE THEN

        //ERROR('You do not have sufficient rights to view payroll!Please contact system administrator.');
    end;
}
