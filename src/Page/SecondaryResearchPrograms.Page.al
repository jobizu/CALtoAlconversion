page 65125 "Secondary Research Programs"
{
    SourceTable = "Secondary Research Program";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("GFA No"; "GFA No")
                {
                    Editable = false;
                }
                field("Research Center"; "Research Center")
                {
                    Editable = false;
                }
                field("Research Program"; "Research Program")
                {
                }
            }
        }
    }
}
