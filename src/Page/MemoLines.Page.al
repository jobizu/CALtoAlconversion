page 56067 "Memo Lines"
{
    SourceTable = "Memo Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field(Rate; Rate)
                {
                }
                field("Total amount"; "Total amount")
                {
                }
            }
        }
    }
}
