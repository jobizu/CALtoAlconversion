page 75005 "Solicitation Procurement Types"
{
    SourceTable = "Solictation Procurement Type";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Solicitation Type"; "Solicitation Type")
                {
                }
                field("Procument Type"; "Procument Type")
                {
                }
                field("Strict Purchase Limits"; "Strict Purchase Limits")
                {
                }
                field("Min Purchase Value (LCY)"; "Min Purchase Value (LCY)")
                {
                }
                field("Max Purchase Value (LCY)"; "Max Purchase Value (LCY)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control9; Outlook)
            {
            }
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; MyNotes)
            {
            }
            systempart(Control12; Links)
            {
            }
        }
    }
}
