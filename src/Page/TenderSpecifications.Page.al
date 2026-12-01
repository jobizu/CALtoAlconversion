page 70024 "Tender Specifications"
{
    SourceTable = "Tender Specifications";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Requisition No"; "Requisition No")
                {
                }
                field(Type; Type)
                {
                }
                field(No; No)
                {
                }
                field(Description; Description)
                {
                }
                field(Specification; Specification)
                {
                }
            }
        }
    }
}
