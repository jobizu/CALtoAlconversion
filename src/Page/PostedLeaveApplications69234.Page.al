page 69234 "Posted Leave Applications.."
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "HR Leave Application";
    SourceTableView = where(Posted = const(true));
    PageType = List;
    CardPageId = "Posted Leave Application";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Application Code"; "Application Code")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Leave Type"; "Leave Type")
                {
                }
                field("Days Applied"; "Days Applied")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("Return Date"; "Return Date")
                {
                }
                field("Application Date"; "Application Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup.Leave=FALSE THEN BEGIN
        IF UserSetup.Leave =FALSE THEN BEGIN
        SETRANGE("Requester ID",USERID);
        END ELSE BEGIN
        FILTERGROUP(2);
        SETRANGE("Requester ID",USERID);
        FILTERGROUP(0)
          END;
        END;
        END;
        //SetSecurityFilterOnRespCenter;
    end;
}
