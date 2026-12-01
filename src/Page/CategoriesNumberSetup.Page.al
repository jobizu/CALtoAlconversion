page 56059 "Categories Number Setup"
{
    SourceTable = "Categories Number Setup";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("copyright Category Code"; "copyright Category Code")
                {
                }
                field("Copyright Category Description"; "Copyright Category Description")
                {
                    Editable = false;
                }
                field("no series"; "no series")
                {
                }
            }
        }
    }
}
