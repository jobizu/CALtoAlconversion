page 56154 "Computer Specification"
{
    SourceTable = "Computer Specifications";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Specs type"; "Specs type")
                {
                }
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
