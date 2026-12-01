page 90004 "Previous CEO's"
{
    SourceTable = "Board Of Directors";
    SourceTableView = where(Category = filter(Board_Member), Status = filter(Inactive), "Ex-officio" = const(true));
    PageType = List;
    CardPageId = "Board Member Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Surname; Surname)
                {
                    Caption = 'Name';
                }
                field("Appointment Date"; "Appointment Date")
                {
                }
                field("Term Expiry Date"; "Term Expiry Date")
                {
                }
                field(Status; Status)
                {
                }
                field("Board Position"; "Board Position")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000010; Notes)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
            systempart(Control1000000012; Links)
            {
            }
        }
    }
}
