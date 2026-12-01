page 90001 "Board Members"
{
    SourceTable = "Board Of Directors";
    SourceTableView = where("Ex-officio" = filter(false | true), Status = filter(Active));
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
                field(Title; Title)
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
