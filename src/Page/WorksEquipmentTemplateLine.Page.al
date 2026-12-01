page 75232 "Works Equipment Template Line"
{
    SourceTable = "Works Equipment Template Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Equipment Type"; "Equipment Type")
                {
                }
                field(Category; Category)
                {
                }
                field(Description; Description)
                {
                }
                field("Minimum Required Qty"; "Minimum Required Qty")
                {
                }
            }
        }
    }
}
