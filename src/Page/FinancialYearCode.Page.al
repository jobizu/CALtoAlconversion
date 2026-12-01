page 65116 "Financial Year Code"
{
    Caption = 'Financial Year Code';
    SourceTable = "Financial Year Code";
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
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
            }
        }
    }
}
