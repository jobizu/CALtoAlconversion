page 56138 "ICT Category"
{
    SourceTable = "ICT Asset Category";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Category; Category)
                {
                }
                field(Code; Code)
                {
                }
                field(Name; Name)
                {
                }
                field("FA Class Code"; "FA Class Code")
                {
                    Visible = false;
                }
                field("FA SubClass"; "FA SubClass")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control8; Outlook)
            {
            }
            systempart(Control9; Notes)
            {
            }
            systempart(Control10; MyNotes)
            {
            }
            systempart(Control11; Links)
            {
            }
        }
    }
}
