page 90005 "Previous Committee Members"
{
    SourceTable = "Board Of Directors";
    SourceTableView = where(Category = filter("Committee Member" | Staff), Status = filter(Inactive));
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
