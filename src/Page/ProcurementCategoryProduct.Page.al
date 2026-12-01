page 75029 "Procurement Category Product"
{
    SourceTable = "Procurement Category Product";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Item No"; "Item No")
                {
                }
                field(Description; Description)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
            }
        }
    }
}
