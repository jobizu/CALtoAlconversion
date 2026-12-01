page 59029 "Fuel Card Lines"
{
    SourceTable = "Vehicle Fuel Card Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Reciept No"; "Reciept No")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Date of Filling"; "Date of Filling")
                {
                }
                field("Vehicle RegNo"; "Vehicle RegNo")
                {
                    LookupPageId = "Fleet Vehicles List";
                }
                field("vehicle Make"; "vehicle Make")
                {
                    Editable = false;
                }
                field(Driver; Driver)
                {
                    LookupPageId = "Fleet Drivers List";
                }
                field("Driver Names"; "Driver Names")
                {
                }
            }
        }
    }
}
