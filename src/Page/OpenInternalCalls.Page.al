page 65084 "Open Internal Calls"
{
    Editable = false;
    Caption = 'Open Internal Calls';
    SourceTable = "Funding Opportunity";
    SourceTableView = where("Grant Class" = const("Internal"), Status = const(Open));
    PageType = List;
    CardPageId = "Funding Opportunity Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Call No."; "Call No.")
                {
                }
                field("Organization ID"; "Organization ID")
                {
                }
                field("Issuing Organization"; "Issuing Organization")
                {
                }
                field("Call Type"; "Call Type")
                {
                }
                field("External Announcement No"; "External Announcement No")
                {
                }
                field("Release Date"; "Release Date")
                {
                }
                field("Application Due Date"; "Application Due Date")
                {
                }
                field("Application date"; "Application date")
                {
                }
                field("Expiration Date"; "Expiration Date")
                {
                }
                field("Home Page"; "Home Page")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
