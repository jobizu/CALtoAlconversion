page 69087 "Manager Activities"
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
            }
            cuegroup(Control1000000015)
            {
                Caption = 'Service Contracts';
                actions
                {
                    action(Action1000000014)
                    {
                        RunObject = page "Service Contract";
                        Caption = 'New Service Contract';
                        RunPageMode = Create;
                    }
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
