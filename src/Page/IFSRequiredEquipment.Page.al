page 75249 "IFS Required Equipment"
{
    SourceTable = "IFS Required Equipment";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Equipment Type Code"; "Equipment Type Code")
                {
                }
                field(Description; Description)
                {
                }
                field(Category; Category)
                {
                }
                field("Minimum Required Qty"; "Minimum Required Qty")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
