page 59102 "Returned File Requisition"
{
    Editable = false;
    Caption = 'Returned File Requisition List';
    InsertAllowed = true;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "File Movement Header";
    SourceTableView = where(Status = const(Approved), "File Movement Status" = const(Returned));
    PageType = List;
    CardPageId = "Returned File Requsition card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("File Number"; "File Number")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Date Requested"; "Date Requested")
                {
                }
                field("Requested By"; "Requested By")
                {
                }
                field("Date Retrieved"; "Date Retrieved")
                {
                }
                field("Responsiblity Center"; "Responsiblity Center")
                {
                }
                field("Expected Return Date"; "Expected Return Date")
                {
                }
                field("Duration Requested"; "Duration Requested")
                {
                }
                field("Date Returned"; "Date Returned")
                {
                }
                field("File Location"; "File Location")
                {
                }
                field("Current File Location"; "Current File Location")
                {
                }
                field("Retrieved By"; "Retrieved By")
                {
                }
                field("Returned By"; "Returned By")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Status; Status)
                {
                }
                field("Issuing File Location"; "Issuing File Location")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
            }
        }
    }

    var
        HRLeaveApp: Record "HR Leave Application";
        HREmp: Record Employee;

    trigger OnOpenPage()
    begin
        HREmp.RESET;
        HREmp.SETRANGE(HREmp."User ID",USERID);
        IF HREmp.GET THEN
        SETRANGE("User ID",HREmp."User ID")
        ELSE
        //user id may not be the creator of the doc
        SETRANGE("User ID",USERID);
    end;
}
