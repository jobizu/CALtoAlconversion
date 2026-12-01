page 59014 "Daily Work Ticket List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Dialy Work Ticket Header";
    PageType = List;
    CardPageId = "Daily Work Ticket Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Daily Work Ticket"; "Daily Work Ticket")
                {
                }
                field("Vehicle Allocated"; "Vehicle Allocated")
                {
                }
                field("Driver Allocated"; "Driver Allocated")
                {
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
        }
    }
}
