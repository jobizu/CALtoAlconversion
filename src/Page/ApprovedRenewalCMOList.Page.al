page 56061 "Approved Renewal CMO List"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "CMO Registration";
    SourceTableView = where(Type = filter(Renewal));
    PageType = List;
    CardPageId = "Approved CMO Renewal";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Name of society"; "Name of society")
                {
                }
                field("Address of society"; "Address of society")
                {
                }
                field("Physical address"; "Physical address")
                {
                }
                field(Class; Class)
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
