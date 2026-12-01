page 69102 "Committee Members"
{
    SourceTable = "Board Of Directors";
    SourceTableView = where(Status = filter(Active));
    PageType = List;
    CardPageId = "Committee Member Card";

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
