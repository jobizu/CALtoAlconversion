page 69044 "Payroll Activities"
{
    Caption = 'Activities';
    SourceTable = "Job Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control1000000004)
            {
                Caption = 'Employees';
                field("'Active Security Officers'"; "Active Employees")
                {
                    Caption = 'Active Employees';
                    DrillDownPageId = "Employee List-P";
                }
                field("Terminated Employees"; "Terminated Employees")
                {
                    Caption = 'Terminated Employees';
                    DrillDownPageId = "Employee List-P";
                }
                field("Seconded Employees"; "Seconded Employees")
                {
                }
                field("Inactive Employees"; "Inactive Employees")
                {
                }
                actions
                {
                    action(Action1000000005)
                    {
                        RunObject = page "Employee Card-HR";
                        Caption = 'New Employee';
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control6)
            {
                Caption = 'Documents Approvals';
                field("Requests to Approve"; "Requests to Approve")
                {
                    DrillDownPageId = "Requests to Approve";
                }
                field("Requests Sent for Approval"; "Requests Sent for Approval")
                {
                    DrillDownPageId = "Approval Entries";
                }
                field("Posted Approved Leave"; "Posted Approved Leave")
                {
                    DrillDownPageId = "Posted Leave Applications";
                }
            }
            cuegroup(Control3)
            {
                Caption = 'Salary Vouchers Processing';
                field("Salary Vouchers"; "Salary Vouchers")
                {
                    DrillDownPageId = "Payroll Processing List";
                }
                field("Approved Salary Vouchers"; "Approved Salary Vouchers")
                {
                    DrillDownPageId = "Payroll Processing List";
                }
                field(Visitors; Visitors)
                {
                    DrillDownPageId = "Visitor Pass List";
                }
            }
            group(Registry)
            {
                field("Registry Files Assigned"; "Registry Files Assigned")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;

        SETFILTER("Date Filter",'>=%1',WORKDATE);
        SETFILTER("User ID Filter",'=%1',USERID);
    end;
}
