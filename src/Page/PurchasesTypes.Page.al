page 70050 "Purchases Types"
{
    SourceTable = "Purchases Types";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Purchase Type"; "Purchase Type")
                {
                }
                field("Purchase Type Description"; "Purchase Type Description")
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000006; Notes)
            {
            }
            systempart(Control1000000007; MyNotes)
            {
            }
            systempart(Control1000000008; Links)
            {
            }
        }
    }
}
