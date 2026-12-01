page 56022 "Language Set-ups"
{
    SourceTable = Language;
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
                field(Name; Name)
                {
                }
                field("Windows Language Name"; "Windows Language Name")
                {
                }
                field("Windows Language ID"; "Windows Language ID")
                {
                }
            }
        }
    }
}
