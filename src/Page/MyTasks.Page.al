page 65132 "My Tasks"
{
    Editable = false;
    SourceTable = "Grant Admin Tasks";
    SourceTableView = where("Source Document Type" = const("Grant Application"));
    PageType = List;
    CardPageId = "Grant Admin Tasks Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Source Document Type"; "Source Document Type")
                {
                    Editable = false;
                }
                field("Sourec Document No."; "Sourec Document No.")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
                field("Team Name"; "Team Name")
                {
                }
                field("Researcher No"; "Researcher No")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Contact No."; "Contact No.")
                {
                }
                field("Task Type"; "Task Type")
                {
                }
                field(Date; Date)
                {
                }
                field(Status; Status)
                {
                }
                field(Priority; Priority)
                {
                }
                field("Research Program"; "Research Program")
                {
                }
                field("Contact Name"; "Contact Name")
                {
                }
                field(Description; Description)
                {
                }
                field(Closed; Closed)
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Research Center Description"; "Research Center Description")
                {
                }
                field("Program Description"; "Program Description")
                {
                }
                field("Contact Company No"; "Contact Company No")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // BC29: Field "Assigned to" does not exist in table Grant Admin Tasks
        // SETRANGE("Assigned to",USERID);
    end;
}
