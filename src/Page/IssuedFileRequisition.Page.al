page 59101 "Issued File Requisition"
{
    Editable = false;
    Caption = 'Issued File Requisition List';
    InsertAllowed = true;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "File Movement Header";
    SourceTableView = where(Status = const(Approved), "File Movement Status" = const(Issued));
    PageType = List;
    CardPageId = "Issued File Requsition card";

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
                    Visible = false;
                }
                field("Account Name"; "Account Name")
                {
                    Visible = false;
                }
                field("Date Requested"; "Date Requested")
                {
                }
                field("Requested By"; "Requested By")
                {
                }
                field("Date Retrieved"; "Date Retrieved")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("File Location"; "File Location")
                {
                    Visible = false;
                }
                field("Current File Location"; "Current File Location")
                {
                    Visible = false;
                }
                field("Retrieved By"; "Retrieved By")
                {
                }
                field("Returned By"; "Returned By")
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                }
                field(Status; Status)
                {
                }
                field("Issuing File Location"; "Issuing File Location")
                {
                    Caption = 'Current File LOcation';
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
