page 56055 "CMO List"
{
    SourceTable = "CMO Registration";
    SourceTableView = where(Type = filter(Registration));
    PageType = List;
    CardPageId = "CMO Registration";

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
