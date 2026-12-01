page 59006 "Vehicle Accidents"
{
    SourceTable = "Vehicle Accident Details";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                    Editable = false;
                }
                field(RegNo; RegNo)
                {
                }
                field(Driver; Driver)
                {
                    LookupPageId = "Fleet Drivers List";
                }
                field("Driver Names"; "Driver Names")
                {
                }
                field("Accident date"; "Accident date")
                {
                }
                field("Accident Details"; "Accident Details")
                {
                }
                field("Police Obstract No"; "Police Obstract No")
                {
                }
            }
        }
    }
}
