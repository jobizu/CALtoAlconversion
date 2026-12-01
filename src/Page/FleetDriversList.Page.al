page 59010 "Fleet Drivers List"
{
    DeleteAllowed = false;
    SourceTable = "Vehicle Drivers";
    PageType = List;
    CardPageId = "Fleet Driver Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Driver; Driver)
                {
                }
                field("Driver Name"; "Driver Name")
                {
                }
                field("Driver License Number"; "Driver License Number")
                {
                }
                field("Last License Renewal"; "Last License Renewal")
                {
                }
                field("Renewal Interval"; "Renewal Interval")
                {
                }
                field("Renewal Interval Value"; "Renewal Interval Value")
                {
                }
                field("Next License Renewal"; "Next License Renewal")
                {
                }
                field("Year Of Experience"; "Year Of Experience")
                {
                }
                field(Grade; Grade)
                {
                }
                field(Active; Active)
                {
                }
            }
        }
    }
}
