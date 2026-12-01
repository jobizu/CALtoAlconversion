page 65126 "Funding Decision List"
{
    SourceTable = "Funding Decision Details";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                    Editable = false;
                }
                field("Decision Code"; "Decision Code")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
