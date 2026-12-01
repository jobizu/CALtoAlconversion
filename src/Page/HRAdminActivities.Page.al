page 69082 "HR Admin Activities"
{
    Caption = 'Activities';
    SourceTable = "Job Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control1000000018)
            {
                Caption = 'Active Employees By Category';
                field("Active Employees"; "Active Employees")
                {
                }
                field("Inactive Employees"; "Inactive Employees")
                {
                }
                field("Terminated Employees"; "Terminated Employees")
                {
                }
                actions
                {
                    action(Action1000000010)
                    {
                        RunObject = page "Employee Card-HR";
                        Caption = 'New Employee';
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control1000000004)
            {
                Caption = 'Employee Leave Applications';
                field("Posted Approved Leave"; "Posted Approved Leave")
                {
                    DrillDownPageId = "Documents E-mailed Log1";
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
    end;
}
