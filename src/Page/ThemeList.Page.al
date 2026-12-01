page 59070 "Theme List"
{
    SourceTable = Themes;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Theme No"; "Theme No")
                {
                }
                field("Theme Name"; "Theme Name")
                {
                }
            }
        }
    }
}
