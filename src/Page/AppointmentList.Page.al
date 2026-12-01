page 70047 "Appointment List"
{
    Editable = false;
    SourceTable = "Tender Commitee Appointment1";
    PageType = List;
    CardPageId = "Commitee Creation";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Appointment No"; "Appointment No")
                {
                }
                field("Tender/Quotation No"; "Tender/Quotation No")
                {
                }
                field("Committee ID"; "Committee ID")
                {
                }
                field("Committee Name"; "Committee Name")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Title; Title)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
