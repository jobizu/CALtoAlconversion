page 59024 "Closed Daily Work Ticket Card"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Dialy Work Ticket Header";
    SourceTableView = where(Status = const(Closed));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Daily Work Ticket"; "Daily Work Ticket")
                {
                }
                field("Vehicle Allocated"; "Vehicle Allocated")
                {
                }
                field("Driver Allocated"; "Driver Allocated")
                {
                    LookupPageId = "Fleet Drivers List";
                }
                field("Date of Request"; "Date of Request")
                {
                }
                field(Status; Status)
                {
                }
                field(Comments; Comments)
                {
                }
                field(Department; Department)
                {
                }
                field("Driver Name"; "Driver Name")
                {
                }
                field("Closed by"; "Closed by")
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
                field("Opening Odometer"; "Opening Odometer")
                {
                }
                field("Closing Odometer"; "Closing Odometer")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Total Km's Covered"; "Total Km's Covered")
                {
                }
            }
            part("Daily Work Ticket Lines"; "Daily Work Ticket Lines")
            {
                SubPageLink = "Daily Work Ticket" = field("Daily Work Ticket");
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Print Work Ticket")
            {
                Promoted = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("Daily Work Ticket","Daily Work Ticket");
                    REPORT.RUN(65016,TRUE,TRUE);
                    RESET;
                end;
            }
        }
    }
}
