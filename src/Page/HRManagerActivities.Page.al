page 69077 "HR Manager Activities"
{
    Caption = 'Activities';
    SourceTable = "Job Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control1000000015)
            {
                Caption = 'Employees By Category';
                field("Active Employees"; "Active Employees")
                {
                    DrillDownPageId = "Employee List-HR";
                }
                field("Inactive Employees"; "Inactive Employees")
                {
                    DrillDownPageId = "Employee List-HR";
                }
                field("Suspended Employees"; "Suspended Employees")
                {
                }
                field("Seconded Employees"; "Seconded Employees")
                {
                }
                field("Terminated Employees"; "Terminated Employees")
                {
                    DrillDownPageId = "Employee List-HR";
                }
                actions
                {
                    action(Action1000000014)
                    {
                        RunObject = page "Employee Card-HR";
                        Caption = 'New Employee';
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control1000000016)
            {
                Caption = 'Employee Leave Applications';
                field("Posted Approved Leave"; "Posted Approved Leave")
                {
                    DrillDownPageId = "Posted Leave Applications";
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

        //SETFILTER("Date Filter",'>=%1',WORKDATE);
    end;
}
