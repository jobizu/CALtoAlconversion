page 50061 "NCST User Details"
{
    SourceTable = User;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("User Name"; "User Name")
                {
                }
                field("Full Name"; "Full Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000011; Notes)
            {
            }
            systempart(Control1000000012; MyNotes)
            {
            }
            systempart(Control1000000013; Links)
            {
            }
        }
    }
}
