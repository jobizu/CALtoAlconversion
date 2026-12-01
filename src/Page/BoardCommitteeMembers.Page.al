page 55001 "Board Committee Members"
{
    SourceTable = "Committee Board Members";
    PageType = List;
    CardPageId = "Committee Member Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Committee; Committee)
                {
                    Visible = false;
                }
                field(Code; Code)
                {
                }
                field("Director No"; "Director No")
                {
                }
                field(Names; Names)
                {
                }
                field(Role; Role)
                {
                }
            }
        }
    }
}
