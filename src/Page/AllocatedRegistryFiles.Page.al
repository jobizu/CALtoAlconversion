page 59121 "Allocated Registry  Files"
{
    Caption = 'File Creation';
    DeleteAllowed = false;
    SourceTable = "Record Creation";
    SourceTableView = where(Status = const(Assigned));
    PageType = List;
    CardPageId = "Record Creation";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("File Type"; "File Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Registry Code"; "Registry Code")
                {
                }
                field("File Classification"; "File Classification")
                {
                }
                field("File Location"; "File Location")
                {
                }
                field("Creation date"; "Creation date")
                {
                }
                field("Created By"; "Created By")
                {
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        FILTERGROUP(2);
        SETRANGE("Assigned Employee",USERID);
        FILTERGROUP(0);
    end;

    trigger OnAfterGetRecord()
    begin
        FILTERGROUP(2);
        SETRANGE("Assigned Employee",USERID);
        FILTERGROUP(0);
    end;
}
