page 59013 "Fleet Requisition List"
{
    DeleteAllowed = false;
    SourceTable = "Transport Requisition";
    PageType = List;
    CardPageId = "Fleet Requisition Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Transport Requisition No"; "Transport Requisition No")
                {
                }
                field(Commencement; Commencement)
                {
                }
                field(Destination; Destination)
                {
                }
                field("Vehicle Allocated"; "Vehicle Allocated")
                {
                }
                field("Driver Allocated"; "Driver Allocated")
                {
                    LookupPageId = "Fleet Drivers List";
                    DrillDownPageId = "Fleet Drivers List";
                }
                field("Requested By"; "Requested By")
                {
                }
                field("Date of Request"; "Date of Request")
                {
                }
                field("Vehicle Allocated by"; "Vehicle Allocated by")
                {
                }
                field("Opening Odometer Reading"; "Opening Odometer Reading")
                {
                }
                field(Status; Status)
                {
                }
                field("Date of Trip"; "Date of Trip")
                {
                }
                field("Purpose of Trip"; "Purpose of Trip")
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
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Loaded to WorkTicket"; "Loaded to WorkTicket")
                {
                }
                field("Time out"; "Time out")
                {
                }
                field("Time In"; "Time In")
                {
                }
                field("Journey Route"; "Journey Route")
                {
                }
                field("Time Requested"; "Time Requested")
                {
                }
                field("Closing Odometer Reading"; "Closing Odometer Reading")
                {
                }
                field("Work Ticket No"; "Work Ticket No")
                {
                }
                field("No of Days Requested"; "No of Days Requested")
                {
                }
                field(Position; Position)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        FILTERGROUP(2);
        SETRANGE("User Id",USERID);
        FILTERGROUP(0);
    end;
}
