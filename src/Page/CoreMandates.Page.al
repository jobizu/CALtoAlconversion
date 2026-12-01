page 80003 "Core Mandates"
{
    SourceTable = "Core Mandates";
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
                field("Core Mandates"; "Core Mandates")
                {
                    MultiLine = true;
                }
            }
        }
    }
}
