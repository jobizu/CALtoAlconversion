page 69055 "Employee List-HR"
{
    Editable = false;
    Caption = 'Employee List';
    SourceTable = Employee;
    PageType = List;
    CardPageId = "Employee Card-HR";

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
                    Editable = false;
                }
                field("Middle Name"; "Middle Name")
                {
                    Editable = false;
                }
                field("Last Name"; "Last Name")
                {
                    Editable = false;
                }
                field("Job Title"; "Job Title")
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
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Department; Department)
                {
                }
                field("Posting Group"; "Posting Group")
                {
                }
                field("Employment Date"; "Employment Date")
                {
                }
                field("Date Of Join"; "Date Of Join")
                {
                }
                field("Emplymt. Contract Code"; "Emplymt. Contract Code")
                {
                }
                field("Salary Scale"; "Salary Scale")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control3; "HR Employees Factbox")
            {
                SubPageLink = "No." = field("No.");
            }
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
}
