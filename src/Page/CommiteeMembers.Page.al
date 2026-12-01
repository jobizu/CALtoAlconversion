page 70048 "Commitee Members"
{
    SourceTable = "Commitee Members";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Employee No"; "Employee No")
                {
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field(Chair; Chair)
                {
                    Visible = false;
                }
                field(Role; Role)
                {
                }
                field(Email; Email)
                {
                    Editable = false;
                }
                field("Nominated Bid Opening"; "Nominated Bid Opening")
                {
                }
            }
        }
    }
}
