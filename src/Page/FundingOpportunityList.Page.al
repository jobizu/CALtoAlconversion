page 65043 "Funding Opportunity List"
{
    Editable = false;
    Caption = 'Funding Opportunity Announcement List';
    DeleteAllowed = false;
    SourceTable = "Funding Opportunity";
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
