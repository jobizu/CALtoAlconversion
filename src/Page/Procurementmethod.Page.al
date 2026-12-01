page 70008 "Procurement method"
{
    SourceTable = "Procurement Method";
    PageType = Card;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Process Type"; "Process Type")
                {
                }
            }
        }
    }
}
