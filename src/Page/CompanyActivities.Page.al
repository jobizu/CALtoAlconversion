page 69103 "Company Activities"
{
    SourceTable = "Company Activities";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Day; Day)
                {
                }
                field(Venue; Venue)
                {
                }
                field(Responsibility; Responsibility)
                {
                }
                field(Costs; Costs)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000017; Notes)
            {
            }
            systempart(Control1000000018; MyNotes)
            {
            }
        }
    }
}
