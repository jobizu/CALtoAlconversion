page 59017 "Travel Requisition Staff"
{
    SourceTable = "Travel Requisition Staff";
    PageType = ListPart;
    CardPageId = "Fleet Requisition Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Req No"; "Req No")
                {
                }
                field("Employee No"; "Employee No")
                {
                    TableRelation = Employee;
                    LookupPageId = "Employee List";
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Position; Position)
                {
                }
                field("Daily Work Ticket"; "Daily Work Ticket")
                {
                    Visible = false;
                }
                field(EntryNo; EntryNo)
                {
                }
            }
        }
    }
}
